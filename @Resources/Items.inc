[Variables]
; ============================================
;  YOUR ITEMS - this is the file you'll edit most.
;
;  To add an item:
;    1. Copy an ItemN block (Icon / Label / Action / Category)
;    2. Increment N to the next unused number (up to 16)
;    3. Point Icon at a PNG (put custom icons in @Resources\Icons\)
;    4. Set Action:
;         - Steam game:  [steam://rungameid/YOURGAMEID]
;         - Program:     ["C:\Path\To\Program.exe"]
;         - Folder:      ["C:\Path\To\Folder"]  (or use %USERPROFILE% for
;                         portability, e.g. ["%USERPROFILE%\Downloads"])
;         - Epic game:   [com.epicgames.launcher://apps/...?action=launch]
;         - Windows Store app: ["C:\Windows\explorer.exe" shell:AppsFolder\PackageName!App]
;         - Recycle Bin: ["C:\Windows\explorer.exe" shell:RecycleBinFolder]
;    5. Category must be exactly: Games / Folders / Apps
;
;  Slots left blank/unused just won't show up, and the panel reflows
;  to fill gaps automatically -- you don't need to worry about which
;  slot number goes where visually.
;
;  These are just example entries to show the pattern -- replace them
;  with your own games, folders, and apps.
; ============================================

; ---- Item 1: Example Steam game ----
; Find a game's Steam ID in its store page URL, e.g.
; store.steampowered.com/app/255710/ -> the ID is 255710
Item1Icon=#@#Icons\placeholder_games.png
Item1Label=Example Game
Item1Action=[steam://rungameid/255710]
Item1Category=Games

; ---- Item 2: Example folder ----
; %USERPROFILE% is a portable stand-in for C:\Users\<you>, so this
; works regardless of your Windows username.
Item2Icon=#@#Icons\placeholder_folders.png
Item2Label=Downloads
Item2Action=["%USERPROFILE%\Downloads"]
Item2Category=Folders

; ---- Item 3: Example app ----
Item3Icon=#@#Icons\placeholder_apps.png
Item3Label=Notepad
Item3Action=["C:\Windows\System32\notepad.exe"]
Item3Category=Apps

; ---- Item 4: Recycle Bin (a genuinely useful one to keep) ----
; The Recycle Bin is a special virtual folder, not a normal path,
; so it needs this specific shell command instead of a plain path.
Item4Icon=#@#Icons\placeholder_apps.png
Item4Label=Recycle Bin
Item4Action=["C:\Windows\explorer.exe" shell:RecycleBinFolder]
Item4Category=Apps

; ---- Items 5-16 are open slots. Copy the pattern above to fill them. ----
Item5Icon=#@#Icons\blank.png
Item5Label=
Item5Action=
Item5Category=

Item6Icon=#@#Icons\blank.png
Item6Label=
Item6Action=
Item6Category=

Item7Icon=#@#Icons\blank.png
Item7Label=
Item7Action=
Item7Category=

Item8Icon=#@#Icons\blank.png
Item8Label=
Item8Action=
Item8Category=

Item9Icon=#@#Icons\blank.png
Item9Label=
Item9Action=
Item9Category=

Item10Icon=#@#Icons\blank.png
Item10Label=
Item10Action=
Item10Category=

Item11Icon=#@#Icons\blank.png
Item11Label=
Item11Action=
Item11Category=

Item12Icon=#@#Icons\blank.png
Item12Label=
Item12Action=
Item12Category=

Item13Icon=#@#Icons\blank.png
Item13Label=
Item13Action=
Item13Category=

Item14Icon=#@#Icons\blank.png
Item14Label=
Item14Action=
Item14Category=

Item15Icon=#@#Icons\blank.png
Item15Label=
Item15Action=
Item15Category=

Item16Icon=#@#Icons\blank.png
Item16Label=
Item16Action=
Item16Category=
