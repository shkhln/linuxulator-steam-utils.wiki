## Not quite to-do list

(Would be nice for somebody else to work on this. Unlikely to be done otherwise.)

### Controller support

For evdev <s>_multimedia/webcamd_ needs a small adjustment [patch](https://gist.github.com/shkhln/12e11fb2980196a42d88ad032051c29b) to 32-bit compat (how small exactly should it be?)</s>, <s>_sysutils/iichid_ needs a 32-bit compat implementation</s>; for direct USB access, as required for Steam Controller and, presumably, DualShock, <s>_devel/linux_libusb_ should be fixed to include both 32-bit and 64-bit libraries.</s>

Note that SDL's evdev backend relies on udev for device discovery, which obviously doesn't work under Linuxulator, thus setting the SDL_JOYSTICK_DEVICE environment variable is necessary.

### Misc game issues

1. <s>Need to extract the Counter-Strike GO startup [fix](https://github.com/shkhln/linuxulator-steam-utils/blob/89b379600511546fe971a1693f1cd104b57e5a34/src/steamfix.c#L262-L300) into a standalone test case</s>. PR [248065](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=248065).
1. <s>Running Borderlands 2 (32-bit, Unreal 3) / Portal 2 (32-bit, Source) with Steam overlay crashes the Steam client on game exit. Probably worth an investigation</s>. PR [248225](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=248225).
1. Some old HL and HL2-based games hang on exit. [Explanation](https://github.com/shkhln/linuxulator-steam-utils/issues/10#issuecomment-663812349). Closest existing PR: [174933](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=174933).

### Proton

#### Linux Proton

Needs a Linux python3 executable: https://gist.github.com/shkhln/b5f9daf67d0a8a9b7d068d795eff68ad. Notably missing 32-bit support: [247327](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=247327). 64-bit games have a fair chance of working already.

Proton >= 5.13 depends on https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/tree/master/pressure-vessel.

#### Native Proton

It's also possible to compile the Valve's Wine fork natively. Running Proton with it requires steamclient.so, which is a closed source binary distributed with the Linux Steam client. We _can_ load steamclient.so with a [glibc ABI shim](https://github.com/shkhln/nvshim), however some Steam functionality, such as futex-based IPC, is a bit too impractical to support that way.

Implementing a _sane_ WoW64 Wine building process is necessary to add this to the Ports. See https://reviews.freebsd.org/D16830 for a rough idea.

### Valve Anti-Cheat

As observed with Counter-Strike GO, when the Steam client starts scanning the game process memory that doesn't end well for it:

```
102054: linux_open("/proc/59273/maps",0x0,0666)     = 107 (0x6b)
102054: linux_open("/proc/59273/mem",0x8000,04441643610) = 108 (0x6c)
102054: linux_fstat64(0x6b,0x41600a10)         = 0 (0x0)
102054: linux_mmap2(0x0,0x1000,0x3,0x22,0xffffffff,0x0) = 604811264 (0x240cb000)
102054: read(107,"00400000-00401000 r-xp 00003000 "...,4096) = 4096 (0x1000)
102054: linux_pread(0x6c,0x2488a3a0,0x4000,0x400000) ERR#-14 'Bad address'
102054: SIGNAL 11 (SIGSEGV) code=SEGV_MAPERR trapno=12 addr=0x0
```

To reproduce: use GOTV to watch matches as a spectator, wait ~20 minutes.

Relevant bugs: <s>[240992](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=240992)</s>, <s>[243155](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=243155)</s>, [248216](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=248216), [248223](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=248223).

### Mesa and the DRI3 segfault

(aka the crash that happens without LIBGL_DRI3_DISABLE=1)

See https://github.com/FreeBSDDesktop/kms-drm/issues/248.
