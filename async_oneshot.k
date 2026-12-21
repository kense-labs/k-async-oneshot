namespace async_oneshot;
import std;
import .internal.async_oneshot_core;

struct Oneshot {
    // 0=pending, 1=resolved, 2=consumed, 3=cancelled
    state: i64 = 0,
    value: i64 = 0,
}

inline fn oneshot_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "oneshot already resolved or closed"; }
    return "no value ready to consume";
}

inline fn resolve_once(ch: Oneshot&, val: i64) -> i64 {
    if ch.state != 0 { return 1; }
    ch.value = val;
    ch.state = 1;
    return 0;
}

inline fn take_value(ch: Oneshot&, out: i64&) -> i64 {
    out = 0;
    if ch.state != 1 { return 2; }
    out = ch.value;
    ch.state = 2;
    return 0;
}

inline fn cancel_once(ch: Oneshot&) -> i64 {
    if async_oneshot_core::is_terminal(ch.state) { return 1; }
    ch.state = 3;
    return 0;
}

inline fn is_pending(ch: Oneshot&) -> bool { return ch.state == 0; }
inline fn is_ready(ch: Oneshot&) -> bool { return ch.state == 1; }
inline fn is_closed(ch: Oneshot&) -> bool { return ch.state >= 2; }

inline fn peek_value(ch: Oneshot&, out: i64&) -> i64 {
    out = 0;
    if ch.state != 1 { return 2; }
    out = ch.value;
    return 0;
}

inline fn reset(ch: Oneshot&) {
    ch.state = 0;
    ch.value = 0;
}
