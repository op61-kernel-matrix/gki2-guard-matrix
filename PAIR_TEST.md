# GKI2 guard A/B test

This repository builds an Android 14 / Linux 6.1.157 GKI2 pair for testing two distinct SuSFS implementations.

| Track | Kernel SuSFS | Manager guard LKM | Purpose |
| --- | --- | --- | --- |
| Inline reference | compiled in | keep off | Baseline for the manager's normal SuSFS Guard screen |
| External guard test | not compiled in | enable auto-load | Proves whether `susfs_guard_lkm-android14-6.1.ko` supplies SuSFS at runtime |

Run **Actions → Build GKI2 guard pair → Run workflow**. It dispatches two verified `6.1.x-android14`, sublevel `157`, **No Root** GKI2 builds. Root remains supplied by the existing KaliSU LKM in `init_boot`; this repository does not build a KernelSU implementation or any manager APK. The only intentional kernel difference is `use_susfs=true` versus `use_susfs=false`.

Do not compare the two tracks with the external guard module enabled on both. That would hide which implementation supplied SuSFS. Keep a restorable stock boot image and test one track at a time.
