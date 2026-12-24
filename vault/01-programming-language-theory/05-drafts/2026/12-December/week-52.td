
## Rust 1.101.0 Announcements

[Announcement Link](https://blog.rust-lang.org/2026/12/24/Rust-1.101.0/)

There are 4 notable changes:

- Build configurations:
  1. `build.profile` for default profile of build commands.
  2. Compiler optimization hints for functions:
     - `#[optimize(size)]` attribute macro.
     - `#[optimize(speed)]` attribute macro.
     - `#[optimize(none)]` attribute macro.
  3. Configuration for enhancing reproducible builds + avoiding leaking of build environment's path:

     ```toml
     [profile.release]
     trim-paths = "objects" # Sanitize absolute paths in build outputs
     ```
- API:
  1. `SyncView` zero-cost wrapper: https://doc.rust-lang.org/std/sync/struct.SyncView.html

     `SyncView<T>` is always `Sync`, regardless of `T`. If `T` is not `Sync`, `SyncView` has no API, thus, memory-safe.

     > In some sense, `SyncView` can be thought of as a compile-time version of a mutex, as the borrow-checker guarantees that only one `&mut` can exist for any value. This is a parallel with the fact that `&` and `&mut` references together can be thought of as a compile-time version of a read-write lock.

Self-rationalization of `SyncView<T>`:

1. In Rust, it's ensured at **compile-time** that:
   - Multiple threads can hold a shared reference `&` to a value.
   - Only one thread can hold an exclusive reference `&mut` while no other threads can hold shared references at the same time.
2. We have a struct that we want to share across threads but it has a field of type `T`, so it can't be shared as-is.
3. We could have used `Mutex` or `Atomic`, but it introduces overhead in cases where we won't actually access these fields when shared across threads.
4. If we don't ever access these fields, technically, we can make the struct unsafely implement `Sync` & ensure we don't ever access those fields when the fields are being shared (no exclusive access).
5. `SyncView` allows us to safely implement this & ensure we can't ever access those fields  when the fields are being shared at compile time.
