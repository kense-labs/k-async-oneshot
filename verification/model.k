import std;
import async_oneshot from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for st in 0..4 {
        for v in 0..4 {
            var ch = async_oneshot::Oneshot { state: st, value: 99 };
            let want = st == 0;
            let rc = async_oneshot::resolve_once(ch, v + 1);
            var ok = true;
            if want {
                if rc != 0 || ch.state != 1 || ch.value != v + 1 { ok = false; }
            } else {
                if rc == 0 || ch.state != st || ch.value != 99 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
