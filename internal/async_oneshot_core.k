namespace async_oneshot_core;
import std;

inline fn is_terminal(state: i64) -> bool {
    return state == 2 || state == 3;
}
