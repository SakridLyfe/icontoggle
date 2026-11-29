// DoubleTake: shares the hidden/shown state between the desktops on every screen.
// A .pragma library is loaded once per QML engine, so all desktop instances see the same list.
.pragma library

var listeners = [];

function register(fn) {
    listeners.push(fn);
}

function unregister(fn) {
    var i = listeners.indexOf(fn);
    if (i !== -1) {
        listeners.splice(i, 1);
    }
}

function setHidden(hidden) {
    for (var i = 0; i < listeners.length; i++) {
        listeners[i](hidden);
    }
}
