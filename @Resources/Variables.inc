[Variables]
; ============================================
;  THEME FILE - edit this to restyle everything
;  Colors are R,G,B,A (0-255 each, A=opacity)
; ============================================

; ---- Colors ----
; Palette inspired by warm lantern-lit windows against deep indigo
; night sky and mist -- amber glow accents, muted blue-grey shadows.
ColorBG=26,29,42,235
ColorHeaderBG=15,17,26,255
ColorAccent=224,168,92,255
ColorAccentHover=241,196,132,255
ColorText=232,222,203,255
ColorTextDim=142,151,168,255
ColorBorder=58,65,84,255

ColorTabActiveBG=224,168,92,255
ColorTabActiveText=22,20,26,255
ColorTabInactiveBG=42,47,63,255
ColorTabInactiveText=150,159,176,255

ColorItemBG=36,40,55,255
ColorItemHoverBG=58,54,58,255
ColorItemBorder=64,71,92,255

ColorToggleBG=24,26,38,255
ColorToggleBorder=224,168,92,255
ColorToggleHoverBG=40,43,58,255

; ---- Fonts ----
; Both ship standard with Windows 10/11, no install needed.
; Segoe Print gives the header a hand-drawn, storybook feel;
; Calibri keeps labels warm but easy to read at small sizes.
FontFace=Calibri
FontFaceHeader=Segoe Print
FontSizeLabel=9
FontSizeHeader=13
FontSizeTab=10

; ---- Layout ----
IconSize=72
ItemSpacingX=20
ItemSpacingY=24
GridCols=4
PanelWidth=560
PanelHeaderHeight=48
PanelTabHeight=38
PanelPadding=24
PanelHeight=670
; Space reserved under each icon for its label text
LabelHeight=38
; Width of each category tab button (4 tabs now: All/Games/Folders/Apps)
TabWidth=110
TabGap=8

; ---- Toggle Button ----
ToggleDiameter=58

; ---- Animation ----
; Easing factor: smaller = slower/smoother glide, larger = snappier
AnimationEase=0.28
; How many pixels off-target before animation is considered "done"
AnimationThreshold=1

; ---- Your items (chained include -- Rainmeter only honors one
;      @Include per section, so Items.inc is pulled in from here
;      instead of as a second @Include line in Panel.ini) ----
@Include=#@#Items.inc
