// Turns Max's audio on again if it didn't really start.
//
// [jit.rtmp.send~] sends silence only while audio is running. If audio fails to
// start (seen once after the Mac rebooted), the stream announces a soundtrack but
// never sends one, and VLC on the displays takes up to 40 s to open it. Max can
// report audio as on when nothing is running, so this watches a signal instead.
//
// inlet 0:  [snapshot~] of a [phasor~], every 5 s. It only changes while audio runs.
// outlet 0: 0 / 1, to [dac~]
// outlet 1: stop / start, to [jit.rtmp.send~]
autowatch = 0;
inlets = 1;
outlets = 2;

var RETRY_CHECKS = 3;      // switch audio off and on after this many still checks (15 s)

var last = null;           // previous value
var still = 0;             // checks in a row without a change
var hasRun = false;        // audio has run at some point since launch
var missed = false;        // the stream was started without audio

var audioOn = new Task(function () { outlet(0, 1); }, this);
var streamOn = new Task(function () { outlet(1, "start"); }, this);

function msg_float(v) {
    var running = last !== null && v !== last;
    var first = last === null;
    last = v;
    if (first) return;

    if (running) {
        if (still) post("Audio is running\n");
        still = 0;
        if (!hasRun && missed) {
            // The sender times its video by the audio once there is any, so a late
            // start would freeze the picture. A new stream starts both together.
            post("Restarting the RTMP stream with audio\n");
            outlet(1, "stop");
            streamOn.schedule(1000);
        }
        hasRun = true;
        return;
    }

    still++;
    if (!hasRun) missed = true;
    if (still % RETRY_CHECKS === 0) {
        post("Audio isn't running, turning it on again\n");
        outlet(0, 0);
        audioOn.schedule(1000);
    }
}

function msg_int(v) { msg_float(v); }

function notifydeleted() { audioOn.cancel(); streamOn.cancel(); }
