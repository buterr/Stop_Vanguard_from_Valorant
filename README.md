============================================================
  Disable-Vanguard.bat
  Stops (STOP) the Riot Vanguard services using ONLY
  built-in Windows commands.

  WHAT IT DOES:
    - Stops the vgc service (Vanguard - user mode)
    - Stops the vgk service (Vanguard - kernel-mode driver)

  WHAT IT DOES NOT DO (on purpose):
    - Does NOT uninstall anything
    - Does NOT delete any services
    - Does NOT change automatic startup (start= stays the same)
    - Does NOT touch, move, or open any Riot/Vanguard file

  RESULT: after you RESTART the PC, Vanguard comes back to
  normal on its own, because automatic startup was kept intact.
 ============================================================



  Note: we do NOT use taskkill on any Riot process.
  Force-killing a Riot process could LOOK like tampering.
  By stopping the vgc service, the tray icon (vgtray) becomes
  harmless on its own and disappears on the next boot.



Note: while it is stopped, Valorant will NOT launch.
       To play it now, just restart the PC.
