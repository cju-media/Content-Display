// Runs the web player: passes on Max's controls, rebuilds the page if it stops
// responding, and reports whether it is healthy.
//
// inlet 0:  [p textControl] messages (as [jit.gl.text] got them), "reel <0-2>",
//           "erase_color r g b a", "folder <0-3> <path>"
// inlet 1:  messages from the page
// outlet 0: to [jit.gl.web]
// outlet 1: 1 / 0, gates the "Playback On" heartbeat to Content-Display-Control
//
// arguments: <gl context> <library folder (optional)>
autowatch = 0;
inlets = 2;
outlets = 2;

var QUIET_MS = 6000;       // no "alive" for this long: rebuild the page
var REBUILD_MS = 20000;    // and again this often while it stays quiet
var GIVE_UP_MS = 75000;    // then stop the heartbeat, so the app gets restarted

// Shared with server/media.js.
var library = String(jsarguments[2] || "").indexOf("/") === 0 ? jsarguments[2] : "/Users/Shared/Content Display";

var settings = {};         // last value of each message, replayed after a page load
var folders = {};
var foldersSaved = true;
var lastAlive = Date.now();
var lastRebuild = Date.now();
var healthy = 1;
var watch = new Task(check, this);
watch.interval = 1000;
watch.repeat();

function anything() {
    var a = arrayfromargs(arguments);
    if (inlet === 1) fromPage(messagename, a);
    else if (messagename === "enable") send("enable", ["enable", a[0] ? 1 : 0]);
    else if (messagename === "reel") send("reel", ["reel", a[0]]);
    else if (messagename === "erase_color") send("color", ["color", a[0], a[1], a[2]]);
    else if (messagename === "folder") setFolder(a[0], a.slice(1).join(" "));
    else send("ch " + messagename, ["ch", messagename].concat(a));
}

function send(key, message) {
    settings[key] = message;
    outlet(0, ["player"].concat(message));
}
send.local = 1;

function fromPage(name, a) {
    if (name === "ready") {
        outlet(0, "player", "library", "file://" + encodeURI(library) + "/");
        for (var k in settings) outlet(0, ["player"].concat(settings[k]));
    } else if (name === "alive") {
        lastAlive = Date.now();
        setHealthy(1);
    } else if (name === "playing") {
        // Not sent now; lets a rebuilt page carry on where this one was.
        settings["resume " + a[1]] = ["resume", a[1]].concat(a.slice(2));
    } else if (name === "skipped") {
        post("Web player skipped " + a.join(" ") + "\n");
    }
}
fromPage.local = 1;

function setHealthy(h) {
    if (h === healthy) return;
    healthy = h;
    post("Web player " + (h ? "is responding" : "is not recovering, stopping the heartbeat") + "\n");
    outlet(1, h);
}
setHealthy.local = 1;

function check() {
    if (!foldersSaved) saveFolders();
    var now = Date.now();
    if (now - lastAlive > GIVE_UP_MS) setHealthy(0);
    if (now - lastAlive > QUIET_MS && now - lastRebuild > REBUILD_MS) {
        lastRebuild = now;
        rebuild();
    }
}
check.local = 1;

// A page stuck in a script can't be reloaded, so replace the whole [jit.gl.web].
function rebuild() {
    post("Web player not responding, rebuilding it\n");
    var p = this.patcher;
    var old = p.getnamed("web");
    var output = p.getnamed("texture");
    if (old) p.remove(old);
    var web = p.newdefault(40, 180, "jit.gl.web", jsarguments[1], "@dim", 1920, 1080, "@fps", 30, "@ui_listen", 0);
    web.varname = "web";
    p.connect(this.box, 0, web, 0);
    p.connect(web, 0, output, 0);
    p.connect(web, 1, this.box, 1);
    outlet(0, "readfile", "player.html");
}
rebuild.local = 1;

// ---- folders, for server/media.js ------------------------------------------

function setFolder(n, path) {
    path = posix(path);
    if (folders[n] === path) return;
    folders[n] = path;
    foldersSaved = false;
    saveFolders();
}
setFolder.local = 1;

// "Macintosh HD:/Users/..." -> "/Users/...", "Other Disk:/x" -> "/Volumes/Other Disk/x"
function posix(path) {
    var m = /^([^\/:]+):(\/.*)$/.exec(path);
    if (!m) return path;
    return /^\/(Users|Volumes|Applications|Library|private|tmp)\//.test(m[2]) ? m[2] : "/Volumes/" + m[1] + m[2];
}
posix.local = 1;

function saveFolders() {
    // Fails until the server has created the library folder; check() retries.
    var f = new File(library + "/folders.json", "write", "TEXT");
    if (!f.isopen) return;
    f.eof = 0;
    f.writestring(JSON.stringify(folders));
    f.close();
    foldersSaved = true;
}
saveFolders.local = 1;

function notifydeleted() { watch.cancel(); }
