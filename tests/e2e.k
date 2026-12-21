import std;
import async_oneshot from "..";

fn main() {
    var ch = async_oneshot::Oneshot { .. };
    var v: i64 = 0;
    // 01: resolve once and consume once
    assert(async_oneshot::resolve_once(ch, 77) == 0 && ch.state == 1);
    assert(async_oneshot::resolve_once(ch, 88) == 1 && ch.value == 77);
    assert(async_oneshot::take_value(ch, v) == 0 && v == 77 && ch.state == 2);
    assert(async_oneshot::take_value(ch, v) == 2);

    // 02: cancelled channel refuses resolve
    var ch2 = async_oneshot::Oneshot { .. };
    assert(async_oneshot::cancel_once(ch2) == 0 && ch2.state == 3);
    let rc_can = async_oneshot::resolve_once(ch2, 11);
    assert(rc_can == 1 && async_oneshot::oneshot_diagnostic(rc_can) == "oneshot already resolved or closed");

    // 03: fresh channel starts pending
    var ch3 = async_oneshot::Oneshot { .. };
    assert(async_oneshot::take_value(ch3, v) == 2);
    assert(async_oneshot::resolve_once(ch3, -5) == 0 && async_oneshot::take_value(ch3, v) == 0 && v == -5);

    // 04: diagnostic coverage for empty / ok states
    assert(async_oneshot::oneshot_diagnostic(0) == "ok");
    assert(async_oneshot::oneshot_diagnostic(2) == "no value ready to consume");

    // 05: state helpers, peek_value, reset
    var ch4 = async_oneshot::Oneshot { .. };
    assert(async_oneshot::is_pending(ch4) && !async_oneshot::is_ready(ch4) && !async_oneshot::is_closed(ch4));
    assert(async_oneshot::peek_value(ch4, v) == 2);
    assert(async_oneshot::resolve_once(ch4, 42) == 0 && async_oneshot::is_ready(ch4));
    assert(async_oneshot::peek_value(ch4, v) == 0 && v == 42 && async_oneshot::is_ready(ch4));
    assert(async_oneshot::take_value(ch4, v) == 0 && v == 42 && async_oneshot::is_closed(ch4));
    async_oneshot::reset(ch4);
    assert(async_oneshot::is_pending(ch4) && async_oneshot::resolve_once(ch4, 99) == 0);
    print("E2E OK");
}
