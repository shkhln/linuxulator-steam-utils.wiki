
A non-exhaustive list of games tested on FreeBSD with Linux emulation:

<table>
  <tr>
    <th>Title</th>
    <th>State</th>
    <th>Date</th>
    <th>Notes</th>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/474030">The Abbey of Crime Extensum</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461915">playable</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/219890">Antichamber</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461940">playable</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/257350">Baldur's Gate 2: Enhanced Edition</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462493">playable</a></td>
    <td>May 10, 2020</td>
    <td>
      <code>sudo mkdir /compat/linux/usr/home</code>,<br/>
      <code>sudo mount_nullfs /usr/home /compat/linux/usr/home</code>,<br/>
      set launch options to <code>HOME=/usr/home/${USER} %command%</code>
    </td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/49520">Borderlands 2</a></td>
    <td>playable</td>
    <td>May 6, 2020</td>
    <td>inconsistent performance; crashes Steam on exit with overlay enabled</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/26800">Braid</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/95300">Capsized</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461940">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/200900">Cave Story+</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/255710">Cities: Skylines</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462379">broken</a></td>
    <td>May 9, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/730">Counter-Strike: Global&nbsp;Offensive</a></td>
    <td>meh</td>
    <td>-</td>
    <td>broken VAC, so only bot matches actually work</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/203770">Crusader Kings&nbsp;2</a></td>
    <td>broken</td>
    <td>May 6, 2020</td>
    <td>"version GLIBCXX_3.4.21 not defined in file libstdc++.so.6"</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/262060">Darkest Dungeon</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462599">playble</a></td>
    <td>May 11, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/236090">Dust: An Elysian Tail</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/38740">EDGE</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461940">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/33680">Eversion</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461940">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/224760">FEZ</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/70">Half-Life</a></td>
    <td>playable</td>
    <td>-</td>
    <td>hangs on exit</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/220">Half-Life 2</a></td>
    <td>playable</td>
    <td>-</td>
    <td>hangs on exit</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/219150">Hotline Miami</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461940">playable</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/321800">Icewind Dale: Enhanced Edition</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462493">playable</a></td>
    <td>May 10, 2020</td>
    <td>
      <code>sudo mkdir /compat/linux/usr/home</code>,<br/>
      <code>sudo mount_nullfs /usr/home /compat/linux/usr/home</code>,<br/>
      set launch options to <code>HOME=/usr/home/${USER} %command%</code>
    </td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/23230">Kairo</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462647">playable</a></td>
    <td>May 11, 2020</td>
    <td>set launch options to <code>LD_PRELOAD=fmodfix.so %command%</code>; reported to crash on exit</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/214560">Mark of the Ninja</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">broken</a></td>
    <td>May 6, 2020</td>
    <td>freeze at loading screen</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/286690">Metro 2033 Redux</a></td>
    <td>broken</td>
    <td>May 7, 2020</td>
    <td>
      <a href="https://github.com/freebsd/freebsd/blob/ed66bb4aaa1a8deb8e05ee526791cbeb36af21fa/sys/kern/imgact_elf.c#L1085-L1090">"Program headers not in the first page"</a>,
      FreeBSD pretends it's a native executable
    </td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/287390">Metro Last Light Redux</a></td>
    <td>broken</td>
    <td>May 7, 2020</td>
    <td>
      <a href="https://github.com/freebsd/freebsd/blob/ed66bb4aaa1a8deb8e05ee526791cbeb36af21fa/sys/kern/imgact_elf.c#L1085-L1090">"Program headers not in the first page"</a>,
      FreeBSD pretends it's a native executable
    </td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/113020">Monaco</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">meh</a></td>
    <td>May 6, 2020</td>
    <td>no sound</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/48700">Mount and Blade: Warband</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462379">broken</a></td>
    <td>May 9, 2020</td>
    <td>"libGLEW.so.2.1: cannot open shared object file: No such file or directory"</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/704450">Neverwinter Nights: Enhanced Edition</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462289">broken</a></td>
    <td>May 8, 2020</td>
    <td>"version GLIBCXX_3.4.21 not defined in file libstdc++.so.6"</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/239430">Q.U.B.E: Director's Cut</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461913">playable</a></td>
    <td>May 6, 2020</td>
    <td>reported to mess up Steam UI (<a href="https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=240989">futexes</a>?)</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/1089130">Quake 2 RTX</a></td>
    <td>playable</td>
    <td>-</td>
    <td>Nvidia needs libnvidia-glvkspirv.so, -cbl.so, -rtcore.so; restart X11 if you see <code>Assertion `buf-&gt;memory != VK_NULL_HANDLE'</code> error</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/300380">Road Redemption</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461940">meh</a></td>
    <td>May 6, 2020</td>
    <td>unstable</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/9480">Saints Row 2</a></td>
    <td>broken</td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/564310">Serious Sam Fusion 2017 (beta)</a></td>
    <td>playable</td>
    <td>May 6, 2020</td>
    <td>Nvidia needs libnvidia-glvkspirv.so; inconsistent performance</td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/234650">Shadowrun Returns</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461919">broken</a></td>
    <td>May 6, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/212070">Star Conflict</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-461228">playable</a></td>
    <td>May&nbsp;1, 2020</td>
    <td></td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/200710">Torchlight 2</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-462599">playble</a></td>
    <td>May 11, 2020</td>
    <td>
      <code>sudo mkdir /compat/linux/usr/home</code>,<br/>
      <code>sudo mount_nullfs /usr/home /compat/linux/usr/home</code>,<br/>
      set launch options to <code>DBUS_SESSION_BUS_ADDRESS=nope HOME=/usr/home/${USER} LD_PRELOAD=fmodfix.so %command%</code>
    </td>
  </tr>
  <tr>
    <td><a href="https://store.steampowered.com/app/268500">XCOM 2</a></td>
    <td><a href="https://forums.FreeBSD.org/threads/steamuxulation-redux.72140/post-449904">playable</a></td>
    <td>Jan&nbsp;14, 2020</td>
    <td>set launch options to <code>LD_PRELOAD=webfix.so %command% --no-sandbox</code></td>
  </tr>
</table>
