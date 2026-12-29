'use strict';

/**
 * Builds the web player's playlist.
 *
 * Watches the folders chosen in Max, and writes playlist.js listing what each
 * one holds. Max's browser can't decode H.264 or HEVC, so videos get a VP9 copy
 * in the library's cache/ folder first; until that copy exists they are left out.
 * Originals are only ever read.
 *
 * The library folder is shared with code/webPlayer.js.
 */

const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const { spawn } = require('child_process');
const { pathToFileURL } = require('url');

const LIBRARY = process.env.CONTENT_DISPLAY_LIBRARY || '/Users/Shared/Content Display';
const CACHE = path.join(LIBRARY, 'cache');
const SCAN_MS = 5000;
const SETTLE_MS = 10000;          // leave files alone while they may still be copying
const KEEP_UNUSED_MS = 30 * 24 * 3600 * 1000;
const RETRY_MS = 3600 * 1000;     // before trying a failed conversion again
const MAX_CLIP_S = 65;            // the player never shows more than 60 s of a clip

const WEB_IMAGE = new Set(['.png', '.jpg', '.jpeg', '.gif', '.webp', '.bmp', '.avif']);
const OTHER_IMAGE = new Set(['.heic', '.heif', '.tif', '.tiff']);
const VIDEO = new Set(['.mp4', '.mov', '.m4v', '.mkv', '.avi', '.mpg', '.mpeg']);

let background = () => null;      // set by start()
let known = { 0: [], 1: [], 2: [], 3: [] };
let written = '';
let busy = null;                  // name being converted
let child = null;                 // its process
const prints = new Map();         // path|size|mtime -> fingerprint
const failed = new Map();         // cache file -> error
const status = { ready: 0, waiting: 0, converting: null, failed: [], error: null };

const url = (p) => pathToFileURL(p).href;

// Identifies a file by its contents, so the daily shuffle renaming files doesn't
// convert them all again.
function fingerprint(file, st) {
  const key = `${file}|${st.size}|${st.mtimeMs}`;
  if (!prints.has(key)) {
    const n = Math.min(st.size, 1 << 20);
    const buf = Buffer.alloc(n);
    const h = crypto.createHash('sha256').update(String(st.size));
    const fd = fs.openSync(file, 'r');
    try {
      for (const at of [0, st.size - n]) h.update(buf.subarray(0, fs.readSync(fd, buf, 0, n, at)));
    } finally {
      fs.closeSync(fd);
    }
    prints.set(key, h.digest('hex').slice(0, 32));
  }
  return prints.get(key);
}

function scanFolder(dir, jobs) {
  const items = [];
  const names = fs.readdirSync(dir).filter((n) => !n.startsWith('.'));
  names.sort((a, b) => a.localeCompare(b, 'en', { numeric: true, sensitivity: 'base' }));
  for (const name of names) {
    const file = path.join(dir, name);
    const ext = path.extname(name).toLowerCase();
    let copyExt = null;
    if (VIDEO.has(ext)) copyExt = '.webm';
    else if (OTHER_IMAGE.has(ext)) copyExt = '.jpg';
    else if (!WEB_IMAGE.has(ext) && ext !== '.webm') continue;
    try {
      const st = fs.statSync(file);
      if (!st.isFile() || !st.size || Date.now() - st.mtimeMs < SETTLE_MS) continue;
      if (!copyExt) {
        items.push({ name, type: ext === '.webm' ? 'video' : 'image', url: `${url(file)}?${Math.round(st.mtimeMs)}` });
        continue;
      }
      const copy = path.join(CACHE, fingerprint(file, st) + copyExt);
      if (fs.existsSync(copy)) {
        const now = new Date();
        if (now - fs.statSync(copy).mtimeMs > 24 * 3600 * 1000) fs.utimesSync(copy, now, now);
        items.push({ name, type: copyExt === '.webm' ? 'video' : 'image', url: url(copy) });
      } else {
        jobs.push({ name, file, copy });
      }
    } catch {
      // Renamed or removed mid-scan, or not readable right now: next scan.
    }
  }
  return items;
}

function writeAtomic(file, data) {
  fs.writeFileSync(file + '.tmp', data);
  fs.renameSync(file + '.tmp', file);
}

function scan() {
  try {
    fs.mkdirSync(CACHE, { recursive: true });
    let folders = {};
    try { folders = JSON.parse(fs.readFileSync(path.join(LIBRARY, 'folders.json'), 'utf8')); } catch { /* Max hasn't run yet */ }
    const jobs = [];
    const next = {};
    for (const n of [0, 1, 2, 3]) {
      if (!folders[n]) { next[n] = []; continue; }
      // A folder that can't be read (sync hiccup, disk away) keeps its last list.
      try { next[n] = scanFolder(folders[n], jobs); } catch { next[n] = known[n]; }
    }
    known = next;

    const body = { folders: next, background: background() };
    if (body.background) body.background = { url: url(body.background.file), fit: body.background.fit };
    const json = JSON.stringify(body);
    if (json !== written || !fs.existsSync(path.join(LIBRARY, 'playlist.js'))) {
      const rev = crypto.createHash('sha1').update(json).digest('hex').slice(0, 12);
      writeAtomic(path.join(LIBRARY, 'playlist.js'), `onPlaylist(${JSON.stringify({ rev, ...body })});\n`);
      written = json;
    }

    const todo = jobs.filter((j) => !failed.has(j.copy));
    status.ready = Object.values(next).flat().length;
    status.waiting = new Set(todo.map((j) => j.copy)).size;
    status.failed = jobs.filter((j) => failed.has(j.copy)).map((j) => ({ name: j.name, error: failed.get(j.copy) }));
    status.error = null;
    if (todo.length && !busy) convert(todo[0]);
  } catch (err) {
    status.error = err.message;
  }
}

function findFfmpeg() {
  // Launched from Max, PATH usually lacks Homebrew.
  return [process.env.FFMPEG, '/usr/local/bin/ffmpeg', '/opt/homebrew/bin/ffmpeg'].find((p) => p && fs.existsSync(p)) || 'ffmpeg';
}

function convert({ name, file, copy }) {
  busy = status.converting = name;
  const tmp = copy.replace(/(\.\w+)$/, '.partial$1');
  const cmd = copy.endsWith('.jpg')
    ? ['/usr/bin/sips', '-s', 'format', 'jpeg', '-Z', '3840', file, '--out', tmp]
    : [findFfmpeg(), '-nostdin', '-v', 'error', '-y', '-i', file, '-t', String(MAX_CLIP_S), '-an', '-sn', '-dn',
       '-vf', "scale=w='min(1920,iw)':h='min(1080,ih)':force_original_aspect_ratio=decrease:force_divisible_by=2,fps=30",
       '-pix_fmt', 'yuv420p', '-c:v', 'libvpx-vp9', '-b:v', '0', '-crf', '31', '-deadline', 'realtime',
       '-cpu-used', '7', '-row-mt', '1', '-tile-columns', '2', '-threads', '2', '-g', '120', '-f', 'webm', tmp];
  // Lowest priority: this shares the machine with live playback.
  child = spawn('/usr/bin/nice', ['-n', '19', ...cmd], { stdio: ['ignore', 'ignore', 'pipe'] });
  let err = '';
  child.stderr.on('data', (d) => { err = (err + d).slice(-500); });
  let done = false;
  const finish = (problem) => {
    if (done) return;
    done = true;
    try {
      if (!problem) fs.renameSync(tmp, copy);
      else { failed.set(copy, problem); setTimeout(() => failed.delete(copy), RETRY_MS).unref(); fs.rmSync(tmp, { force: true }); console.error(`Could not convert ${name}: ${problem}`); }
    } catch (e) { failed.set(copy, e.message); }
    busy = status.converting = child = null;
    scan();
  };
  child.on('error', (e) => finish(e.message));
  child.on('close', (code) => finish(code === 0 && fs.existsSync(tmp) && fs.statSync(tmp).size ? null : err.trim() || `exit ${code}`));
}

function removeUnused() {
  try {
    for (const n of fs.readdirSync(CACHE)) {
      const f = path.join(CACHE, n);
      if (Date.now() - fs.statSync(f).mtimeMs > KEEP_UNUSED_MS) fs.rmSync(f);
    }
  } catch { /* nothing cached yet */ }
}

/** getBackground returns { file, fit } or null. */
function start(getBackground) {
  background = getBackground;
  // Don't leave a conversion running when Content-Display-Control resets the server.
  process.on('exit', () => child && child.kill('SIGKILL'));
  for (const sig of ['SIGINT', 'SIGTERM', 'SIGHUP']) process.on(sig, () => process.exit(0));
  removeUnused();
  setInterval(removeUnused, 24 * 3600 * 1000);
  scan();
  setInterval(scan, SCAN_MS);
}

module.exports = { start, scan, status, LIBRARY };
