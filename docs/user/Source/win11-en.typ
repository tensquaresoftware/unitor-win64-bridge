// Converted from the Markdown Windows 11 English guide — keep in sync with win11-fr.typ.
#import "theme.typ": callout, shot-todo

= Before you start
<before-you-start>

#strong[Unitor Win64 Bridge] lets you use an #strong[Emagic MT4] MIDI interface on #strong[Windows 64-bit]. After Apple acquired Emagic in July 2002, no official driver remained for modern 64-bit Windows. The last Windows driver Emagic shipped only supported #strong[32-bit] systems (Windows 98 / 2000 / XP).

This source-available project (Ten Square Software) is a community #strong[hobby] effort: public sources on GitHub, #strong[no] paid code-signing certificate, and #strong[no] promise that installation alone always succeeds on every brand-new PC.

#callout[
  #strong[Installer and Companion language] — Setup and #strong[Unitor Win64 Companion] are shown in #strong[English]. Labels quoted below match the on-screen text. French edition: #emph[Unitor Win64 Bridge — Guide utilisateur Windows 11] (PDF).
]

== What this version covers
<what-this-version-covers>

- The #strong[MT4] works now: it is the model that has been tested and documented.
- #strong[AMT8] support is planned soon.
- The original #strong[Unitor8] has no USB, so this Bridge cannot use it.
- #strong[Unitor8 mk2] remains possible later: it is the USB model.
- This release does #strong[not] yet present AMT8 or Unitor8 mk2 as supported.

== Two editions of the Bridge
<two-editions-of-the-bridge>

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    table.header([Edition], [Windows], [How MIDI reaches your software], [Installation]),
    [#strong[This guide]], [#strong[Windows 11]], [#strong[Windows MIDI Services] (built in)], [Relatively simple],
    [Other guide], [#strong[Windows 10]], [#strong[virtualMIDI] (Tobias Erichsen) — install it yourself], [More technical],
  ),
  kind: table,
)

This Windows 11 edition is usually the simplest if your PC supports it. virtualMIDI is #strong[never] redistributed with the Bridge. The Windows 10 guide explains why and how.

Still on Windows 10? Open the #emph[Windows 10 User Guide] (PDF). The choice page remains `docs/user/README.md` in the repository.

= Check the prerequisites
<check-the-prerequisites>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Need], [Detail]),
    [#strong[Computer]], [#strong[Windows 11], #strong[64-bit], with #strong[Windows MIDI Services] available],
    [#strong[Hardware]], [An #strong[Emagic MT4] MIDI interface],
    [#strong[Extra MIDI driver]], [#strong[Not required] — you do #strong[not] install virtualMIDI],
  ),
  kind: table,
)

If Windows MIDI Services is missing, the Bridge #strong[refuses] to pretend everything is fine when no MIDI ports appear. Update Windows, or use the Windows 10 edition if that is your machine.

== Software you may use later
<software-you-may-use-later>

For everyday checks, open #strong[your usual music software] (your DAW) — for example Ableton Live, Cubase, Reaper, Bitwig. Any editor that can send and receive MIDI notes, controllers (CC), or SysEx is fine for a first try.

= Install the Bridge
<install-the-bridge>

Download the installer from this project’s #link("https://github.com/tensquaresoftware/unitor-win64-bridge/releases")[Releases] page — not a random mirror. The name looks like:

`unitor-win64-bridge-0.1.0-win11-wms-setup.exe`

+ Plug in the #strong[MT4] (power + USB) #strong[before] or while running the installer — the wizard does #strong[not] pause to ask you to plug it in.
+ Run the installer you downloaded.
+ Accept the suggested folder, usually: \
  `C:\Program Files\Ten Square Software\Unitor Win64 Bridge\`
+ Allow the Administrator prompt #strong[once].
+ Wait for a clear heading: #strong[Installation successful]. If a check failed, the heading is #strong[Installation incomplete] — that is #strong[not] a successful install.

#shot-todo[
  #strong[Screenshot to add later.] Installer finish pages: #strong[Installation successful], and the failed case #strong[Installation incomplete].
]

Install succeeds when Windows 11 with Windows MIDI Services is available, USB association (WinUSB) is OK, and automatic start is registered. If after install your DAW shows no `MT4 In` / `MT4 Out` ports, that is #strong[not] a successful install. Fix the problem instead of treating an empty port list as OK.

#callout[
  #strong[One installer at a time.] The Windows 11 and Windows 10 installers share the #strong[same Windows product identity]. Installing one #strong[replaces] the other under Program Files and rewires automatic start.
]

#strong[WinUSB] is already in Windows. On a brand-new PC, Windows often refuses to associate the MT4 with that driver on its own, because there is no signed #strong[trusted catalog] — this project does not provide one.

If the installer’s WinUSB step #strong[succeeds], USB is ready. If that step #strong[fails], follow #link(<associate-the-mt4-with-winusb>)[Associate the MT4 with WinUSB].

= Pass the Windows SmartScreen warning
<pass-the-windows-smartscreen-warning>

Windows may show #strong[Microsoft Defender SmartScreen] (“Windows protected your PC”). That can happen when a file is #strong[unsigned], or signed but #strong[not yet trusted by reputation]. A warning does #strong[not] automatically mean malware.

#strong[Only continue if you downloaded the installer from this project’s Releases.]

To check whether #strong[this] file is signed: right-click → #strong[Properties] → #strong[Digital Signatures]. If that tab is missing, the file is typically #strong[unsigned]. This community project does not buy an Authenticode certificate, whose yearly cost is very high.

When your PC’s policy allows it:

+ Choose #strong[More info].
+ Choose #strong[Run anyway].

#shot-todo[
  #strong[Screenshot to add later.] SmartScreen window “Windows protected your PC”, with #strong[More info] expanded and #strong[Run anyway] visible.
]

Alternate: right-click the installer → #strong[Properties] → enable #strong[Unblock] if shown, then Apply / OK, and run it again.

Do #strong[not] turn SmartScreen off globally. On managed PCs, policy may block #strong[Run anyway].

= Use automatic start
<use-automatic-start>

After installation, #strong[Unitor Win64 Bridge] starts on its own when you sign in to Windows. It is #strong[not] a Windows service for every account: it is a program tied to #strong[your user session].

Once you are signed in (or after you plug in the MT4), Windows should show ports #strong[`MT4 In 1`], #strong[`MT4 In 2`], #strong[`MT4 Out 1`] … #strong[`MT4 Out 4`]. You can also start #strong[Unitor Win64 Bridge] from the Start menu.

The same Start menu folder includes #strong[Unitor Win64 Companion]. After sign-in, the Companion sits as an icon next to the clock; the window stays hidden until you click the icon. Uncheck #strong[Start with Windows] in the Companion if you only want it from the Start menu. That checkbox does not turn Bridge Auto-Start on or off.

#shot-todo[
  #strong[Screenshot to add later.] Start menu folder Unitor Win64 Bridge, showing Bridge, Companion, and Unregister Auto-Start.
]

To #strong[turn off] automatic start: open the Bridge folder in the Start menu and choose #strong[Unregister Auto-Start]. That does #strong[not] stop Companion #strong[Start with Windows].

Uninstalling removes automatic start #strong[only] for the Windows user who runs the uninstall. On another account, sign in and choose #strong[Unregister Auto-Start] (or run `Bridge.exe --unregister-auto-start`). For Companion, uncheck #strong[Start with Windows] #strong[before] uninstall. After uninstall, that other account can still try to launch a removed Companion at sign-in — turn off #strong[Unitor Win64 Companion] under Settings → Apps → Startup.

WinUSB association may leave #strong[Driver Store] leftovers after uninstall. That is a Windows residual, not a Bridge “ghost” MIDI port.

= Read the MT4 front-panel lights
<read-the-mt4-front-panel-lights>

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Light], [Colour], [What it means]),
    [#strong[MIDI In]], [Red], [Blinks when the MT4 #strong[receives] MIDI],
    [#strong[MIDI Out]], [Green], [Blinks when the MT4 #strong[sends] MIDI],
    [#strong[Patch]], [Red], [Related to MT4 Patch mode (outside everyday use of this release)],
    [#strong[USB]], [Orange], [Usually: MT4 powered over USB and the computer link is active],
  ),
  kind: table,
)

If the orange #strong[USB] light stays off while the cable is plugged in, check power, the USB cable, then that the Bridge is running.

#shot-todo[
  #strong[Screenshot to add later.] MT4 front panel with the MIDI In, MIDI Out, Patch, and USB lights labelled.
]

= Try your first MIDI notes
<try-your-first-midi-notes>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Direction], [Names in Windows]),
    [#strong[Inputs]], [`MT4 In 1`, `MT4 In 2`],
    [#strong[Outputs]], [`MT4 Out 1` … `MT4 Out 4`],
  ),
  kind: table,
)

+ Confirm #link(<install-the-bridge>)[Install the Bridge] and #link(<use-automatic-start>)[Use automatic start] (or launch the Bridge once).
+ Plug in the MT4.
+ Open #strong[your usual DAW].
+ Enable at least #strong[`MT4 In 1`] and #strong[`MT4 Out 1`].
+ Send notes (or controllers) and check the other direction.

#shot-todo[
  #strong[Screenshot to add later.] A DAW MIDI settings page listing `MT4 In 1`, `MT4 In 2`, and `MT4 Out 1` … `MT4 Out 4`.
]

== Wake Computer Mode
<wake-computer-mode>

The MT4 has a state called #strong[Computer Mode]: it must “wake up” before it talks cleanly to the computer. First send some #strong[ordinary MIDI] — a few notes, or a short controller (CC) move — from your DAW to an #strong[`MT4 Out`] port.

Only then start a SysEx exchange. #strong[SysEx alone does not wake] Computer Mode.

== Use several applications at once
<use-several-applications-at-once>

#strong[Ableton Live] and #strong[MIDI-OX] can open the same `MT4 In` / `MT4 Out` ports together on this Windows MIDI Services path. The Bridge does #strong[not] add its own “one client only” lock.

Do #strong[not] assume a fixed “about eight clients” ceiling on Windows MIDI Services: that figure comes from the #strong[Windows 10 / virtualMIDI] path. On Windows 11, two hosts at once is the proven comfort bar for this guide.

If a program refuses to open a port that is already in use, or shows “exclusive”, “exclusive mode”, or “device in use”:

+ That is usually a #strong[host / Windows] setting — #strong[not] a Bridge policy Fail. Turn off exclusive MIDI options in the DAW if present.
+ Close the other DAW / editor that still holds the port, then rescan MIDI.
+ If the MT4 #strong[Patch] light is on and the #strong[USB] light is off, or MIDI stops in every app at once: use #link(<recover-when-midi-is-stuck>)[Recover when MIDI is stuck]. Use #strong[Restart Bridge Session] in Companion. Do not launch Bridge again after that restart.

= Try your first SysEx transfer
<try-your-first-sysex-transfer>

+ Bridge running; ports visible.
+ Send a short ordinary MIDI message for Computer Mode.
+ In #strong[your usual DAW] or synthesizer editor, select the matching ports and complete a short SysEx exchange (for example with #link("https://github.com/tensquaresoftware/matrix-control")[Matrix-Control], by Ten Square Software).

If you #strong[unplug the MT4 in the middle] of a dump: plug it back in, rescan MIDI, restart the session if needed, then retry SysEx. A Windows reboot is #strong[not] the normal recovery.

= Fix common problems
<fix-common-problems>

== Windows MIDI Services is missing
<windows-midi-services-is-missing>

If the installer refuses to start, or ports stay empty:

+ Close your DAW and quit #strong[Unitor Win64 Bridge].
+ #strong[Reboot] the PC.
+ After sign-in, open #strong[Settings → Windows Update] and install pending updates.
+ If Microsoft shows a #strong[Windows MIDI Services] / MIDI enablement step, follow that screen — #strong[no] PowerShell Admin is required for this musician edition.
+ Run the Windows 11 installer again, or launch the Bridge once and rescan MIDI in the DAW.

Still on Windows 10 hardware? Use the #emph[Windows 10 User Guide] (PDF).

== Associate the MT4 with WinUSB
<associate-the-mt4-with-winusb>

The installer reports that it could not associate the MT4 with WinUSB; install is often rolled back, with the heading #strong[Installation incomplete]. On a brand-new PC, Windows often refuses the package for lack of a #strong[trusted catalog]. In that case, use the free tool #link("https://zadig.akeo.ie/")[Zadig].

=== Before you start
<zadig-before-you-start>

+ Plug in the #strong[MT4] (power + USB).
+ If practical, temporarily unplug other unused USB devices.
+ Download Zadig from the official site (a single `.exe`).
+ Launch Zadig. Accept Administrator confirmation if Windows asks.

=== Steps in Zadig
<steps-in-zadig>

+ Open the #strong[Options] menu and enable #strong[List All Devices]. Without this, the MT4 may not appear.
+ Open the device drop-down. The MT4 often shows as #strong[Unknown Device] — #strong[do not] trust the name alone.
+ Look at the #strong[USB ID] area: pick the line whose codes are #strong[`086A`] (Emagic vendor) and #strong[`0003`] (MT4 product).
  - The text `MI_02` does #strong[not] always appear in the device name.
  - If a third number is shown (often `02`), that is the composite USB interface the Bridge targets (#strong[MI_02], `USB\VID_086A&PID_0003&MI_02`).
  - #strong[Do not] pick another line (mouse, keyboard, hub).
+ (Recommended) Tick #strong[Edit], replace the generic name with #strong[`MT4`], then confirm.
+ To the right of the green arrow, choose #strong[WinUSB] (not libusb-win32 or libusbK).
+ Click #strong[Install Driver] or #strong[Replace Driver].
+ Wait for the success message, then close Zadig.

#shot-todo[
  #strong[Screenshot to add later.] Zadig with #strong[List All Devices] on, USB ID `086A` / `0003` selected, and WinUSB as the replacement driver.
]

=== Afterwards
<zadig-afterwards>

+ Re-run the Bridge installer if it rolled back.
+ Launch #strong[Unitor Win64 Bridge].
+ Confirm your DAW lists `MT4 In` / `MT4 Out` ports.

If several lines show `086A` / `0003`, stop: associate only one interface (the one with interface number `02` / #strong[MI_02] if visible).

== No ports visible
<no-ports-visible>

+ Bridge running.
+ MT4 plugged in.
+ Windows MIDI Services available.
+ MIDI device rescan in your DAW.
+ If needed, #strong[Unitor Win64 Companion] → #strong[Restart Bridge Session], then rescan.

== No SysEx reply
<no-sysex-reply>

Send controllers or notes first for #strong[Computer Mode], then retry SysEx.

= Recover when MIDI is stuck
<recover-when-midi-is-stuck>

Start with #strong[Unitor Win64 Companion] from the Start menu, or click its icon next to the clock. Closing the window hides it there; right-click the icon → #strong[Exit] to quit.

The window is in English. It shows:

- #strong[Bridge session:] OK / Failed / Incomplete
- #strong[Windows MIDI Services:] OK / Not responding / Unknown
- #strong[MT4 USB:] connected / not seen / unknown
- #strong[MIDI ports present:] with Inputs and Outputs lines
- a #strong[Companion:] line for what it is doing
- the #strong[Start with Windows] checkbox
- the #strong[Restart Bridge Session] and #strong[Repair Windows MIDI Service] buttons

#shot-todo[
  #strong[Screenshot to add later.] Unitor Win64 Companion window, plus the tray icon next to the clock.
]

Recover #strong[without] PowerShell and #strong[without] an Administrator terminal:

+ Close your DAW (and other MIDI apps) if you are about to repair Windows MIDI.
+ Open #strong[Unitor Win64 Companion].
+ Use #strong[Restart Bridge Session] to stop the Bridge, then start #strong[one] Windows MIDI Services session.
+ If Windows MIDI is stuck, use #strong[Repair Windows MIDI Service]. Windows may ask for permission. If you cancel, repair does not run.
+ If the Companion says #strong[MT4 USB: not seen], unplug and replug the MT4, then rescan MIDI. While the Bridge is running, the Companion treats USB as connected. If you unplugged the MT4 while the Bridge was still up, use #strong[Restart Bridge Session].

#strong[Last resort:] reboot the PC only if the Companion cannot recover. After sign-in, open #strong[Unitor Win64 Companion] and use #strong[Restart Bridge Session] or #strong[Repair Windows MIDI Service] if needed.

= Unplug and replug the MT4
<unplug-and-replug-the-mt4>

+ Unplug: that interface’s ports disappear.
+ Plug back in: the Bridge recreates the ports.
+ If needed, rescan MIDI, or use #strong[Unitor Win64 Companion] → #strong[Restart Bridge Session], then rescan.
+ When the cable is missing, the Companion shows: “Unplug the MT4 USB cable, plug it back in, then use Restart Bridge Session and rescan MIDI in your DAW.”

A Windows reboot is #strong[not] the unplug/replug fix.

= Know what works and what does not
<know-what-works-and-what-does-not>

#figure(
  table(
    columns: (1fr, 1fr),
    table.header([This edition does], [This edition does not]),
    [Install #strong[without] virtualMIDI], [Installer-alone WinUSB success on every clean PC],
    [WinUSB via the installer, otherwise guided Zadig], [Ship or embed virtualMIDI],
    [2 inputs / 4 outputs as `MT4 In` / `MT4 Out`], [A paid Authenticode certificate / silent SmartScreen],
    [Notes, controllers, clock / transport, MTC, SysEx], [Promise Windows 10 on this edition],
    [Automatic start without daily Administrator], [Patch mode, LTC/VITC, Fast Mode / AMT, cascaded Emagic topologies],
    [Unplug/replug with rescan], [AMT8 or Unitor8 mk2 presented as supported today],
    [Second MT4 naming], [A custom kernel MIDI driver],
  ),
  kind: table,
)

Deeper licence notes for contributors: #link("https://github.com/tensquaresoftware/unitor-win64-bridge/blob/main/docs/dev/license-and-backends.md")[license-and-backends.md].

= Use two MT4 interfaces
<use-two-mt4-interfaces>

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Interface], [Port names]),
    [#strong[First]], [`MT4 In N` / `MT4 Out N`],
    [#strong[Second and later]], [`MT4 #2 In N` / `MT4 #2 Out N`, and so on],
  ),
  kind: table,
)

This guide mainly covers daily use of #strong[one] MT4. Port names for a second unit exist, but that does #strong[not] mean two MT4s plugged in at once were fully validated in the lab. For the proven path, start with a #strong[single] interface.

= Glossary
<glossary>

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([Term], [Full name], [Plain meaning]),
    [#strong[MT4]], [Emagic MT4], [Four-port MIDI interface this release targets],
    [#strong[Bridge]], [Unitor Win64 Bridge], [The Windows program that connects the MT4 to your DAW],
    [#strong[Companion]], [Unitor Win64 Companion], [Status and recovery window, Windows 11 edition],
    [#strong[DAW]], [Digital Audio Workstation], [Your usual music software],
    [#strong[Windows MIDI Services]], [Microsoft MIDI stack on Windows 11], [Creates the ports with no virtualMIDI install],
    [#strong[WinUSB]], [Windows USB user-mode driver], [How Windows talks to the MT4 once associated],
    [#strong[Zadig]], [Third-party association helper], [Used when the installer cannot associate WinUSB],
    [#strong[SmartScreen]], [Microsoft Defender SmartScreen], [Windows warning — use #strong[Run anyway] only for this project’s Releases],
    [#strong[Trusted catalog]], [Signed driver catalog Windows trusts], [Missing here — guided Zadig is the hobby workaround],
    [#strong[SysEx]], [System Exclusive], [MIDI messages used for synth dumps / editor sessions],
    [#strong[Computer Mode]], [Emagic MT4 behaviour], [MT4 “awake for computer” state — ordinary MIDI before SysEx],
    [#strong[Automatic start]], [Auto-Start], [Bridge launches with your Windows user session],
    [#strong[virtualMIDI]], [Tobias Erichsen driver], [Windows 10 edition only],
    [#strong[MI_02]], [USB interface \#02], [In Zadig: #box[#strong[`086A` / `0003`]]],
  ),
  kind: table,
)
