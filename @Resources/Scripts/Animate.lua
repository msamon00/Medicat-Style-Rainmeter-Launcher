-- Animate.lua
-- Handles the slide-up / slide-down easing animation for Panel.ini
-- (Initialize/Update/Toggle/Close), plus the category filter tabs
-- and reflowing grid layout (SelectTab/ApplyFilter below).

ItemCount = 16 -- bump this if you add slots past 16 in Items.inc

function Initialize()
    isOpen = false
    animating = false
    animFrames = 0
    maxAnimFrames = 180 -- ~3 seconds at 60fps -- hard ceiling, see Update()

    ease = tonumber(SKIN:GetVariable('AnimationEase')) or 0.28
    threshold = tonumber(SKIN:GetVariable('AnimationThreshold')) or 1

    panelWidth = tonumber(SKIN:GetVariable('PanelWidth')) or 560
    panelHeight = tonumber(SKIN:GetVariable('PanelHeight')) or 430

    -- Anchor the panel just above/right-aligned with the toggle button.
    -- Adjust these two lines if you move the Toggle button elsewhere.
    anchorX = SKIN:GetVariable('SCREENAREAWIDTH') - panelWidth - 30
    hiddenY = SKIN:GetVariable('SCREENAREAHEIGHT') + 20
    shownY  = SKIN:GetVariable('SCREENAREAHEIGHT') - panelHeight - 100

    currentY = hiddenY
    targetY = hiddenY

    currentAlpha = 0
    targetAlpha = 0

    SKIN:Bang('!Move', anchorX, currentY)
    SKIN:Bang('!SetTransparency', 0)

    -- Default tab shown when the panel first opens
    SelectTab('All')
end

function Update()
    if animating then
        animFrames = animFrames + 1

        currentY = currentY + (targetY - currentY) * ease
        currentAlpha = currentAlpha + (targetAlpha - currentAlpha) * ease

        -- Safety cap: even in an edge case where the easing math never
        -- quite settles (e.g. a double-triggered click flipping the
        -- target mid-animation), force it to stop after ~3 seconds
        -- instead of running the redraw loop forever.
        if math.abs(targetY - currentY) < threshold or animFrames > maxAnimFrames then
            currentY = targetY
            currentAlpha = targetAlpha
            animating = false
            animFrames = 0
        end

        SKIN:Bang('!Move', anchorX, math.floor(currentY))
        SKIN:Bang('!SetTransparency', math.floor(currentAlpha))
    end
    return ''
end

-- Called by Toggle.ini's click action
function Toggle()
    if isOpen then
        targetY = hiddenY
        targetAlpha = 0
        isOpen = false
    else
        targetY = shownY
        targetAlpha = 255
        isOpen = true
    end
    animFrames = 0
    animating = true
end

-- Called if the user clicks outside the panel (see Panel.ini ClickThrough logic)
function Close()
    if isOpen then
        targetY = hiddenY
        targetAlpha = 0
        isOpen = false
        animFrames = 0
        animating = true
    end
end

-- Recolors the 4 tab buttons so the selected one is highlighted, then
-- reflows the grid to show only the matching items.
function SelectTab(name)
    local activeBG = SKIN:GetVariable('ColorTabActiveBG')
    local activeText = SKIN:GetVariable('ColorTabActiveText')
    local inactiveBG = SKIN:GetVariable('ColorTabInactiveBG')
    local inactiveText = SKIN:GetVariable('ColorTabInactiveText')
    local tabWidth = SKIN:GetVariable('TabWidth')
    local tabHeight = SKIN:GetVariable('PanelTabHeight')

    local tabs = {'All', 'Games', 'Folders', 'Apps'}
    for _, t in ipairs(tabs) do
        local bg = inactiveBG
        local text = inactiveText
        if t == name then
            bg = activeBG
            text = activeText
        end
        SKIN:Bang('!SetOption', 'Tab'..t, 'Shape', 'Rectangle 0,0,'..tabWidth..','..tabHeight..',6 | Fill Color '..bg)
        SKIN:Bang('!SetOption', 'Tab'..t..'Text', 'FontColor', text)
    end

    ApplyFilter(name)
end

-- Repositions every item that matches the selected category into a
-- compact grid (no gaps), and hides everything else. This is what
-- makes the Folders/Apps tabs show items starting from the top-left
-- instead of sitting wherever their fixed slot number would place them.
function ApplyFilter(category)
    local padding = tonumber(SKIN:GetVariable('PanelPadding'))
    local header = tonumber(SKIN:GetVariable('PanelHeaderHeight'))
    local tabH = tonumber(SKIN:GetVariable('PanelTabHeight'))
    local iconSize = tonumber(SKIN:GetVariable('IconSize'))
    local spacingX = tonumber(SKIN:GetVariable('ItemSpacingX'))
    local spacingY = tonumber(SKIN:GetVariable('ItemSpacingY'))
    local labelH = tonumber(SKIN:GetVariable('LabelHeight'))
    local cols = tonumber(SKIN:GetVariable('GridCols'))
    local gridTop = header + tabH + padding

    local rank = 0
    for i = 1, ItemCount do
        local cat = SKIN:GetVariable('Item'..i..'Category')
        local visible = (cat ~= nil and cat ~= '') and (category == 'All' or cat == category)

        local bgName = 'Item'..i..'BG'
        local iconName = 'MeterItem'..i..'Icon'
        local labelName = 'MeterItem'..i..'Label'

        if visible then
            local col = rank % cols
            local row = math.floor(rank / cols)
            local x = padding + col * (iconSize + spacingX)
            local y = gridTop + row * (iconSize + labelH + spacingY)

            SKIN:Bang('!ShowMeter', bgName)
            SKIN:Bang('!ShowMeter', iconName)
            SKIN:Bang('!ShowMeter', labelName)
            SKIN:Bang('!SetOption', bgName, 'X', x)
            SKIN:Bang('!SetOption', bgName, 'Y', y)
            SKIN:Bang('!SetOption', iconName, 'X', x + 8)
            SKIN:Bang('!SetOption', iconName, 'Y', y + 8)
            SKIN:Bang('!SetOption', labelName, 'X', x + iconSize / 2)
            SKIN:Bang('!SetOption', labelName, 'Y', y + iconSize + 6)

            rank = rank + 1
        else
            SKIN:Bang('!HideMeter', bgName)
            SKIN:Bang('!HideMeter', iconName)
            SKIN:Bang('!HideMeter', labelName)
        end
    end

    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end
