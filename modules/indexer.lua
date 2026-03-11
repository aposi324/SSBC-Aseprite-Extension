local indexer = {}

local utils = require("modules/utils")
function indexer.buildPaletteLookup(pimg)
    local lookup = {}
    for pit in pimg:pixels() do
        local pixel = pit()
        local c = Color(pixel)
        local key = c.red * 65536 + c.green * 256 + c.blue
        if lookup[key] == nil then
            lookup[key] = pit.x
        end
    end
    return lookup
end

function indexer.indexImage(img, paletteLookup)
    for it in img:pixels() do
        local pixel = it()
        local c = Color(pixel)
        if c.alpha > 0 then
            local key = c.red * 65536 + c.green * 256 + c.blue
            local index = paletteLookup[key]
            if index then
                it(app.pixelColor.rgba(index, index, index, c.alpha))
            end
        end
    end
end

function indexer.reindexSprite(spr)
    local palImg = utils.getPaletteImage(spr)
    if not palImg then return end

    local paletteLookup = indexer.buildPaletteLookup(palImg)

    app.transaction("SSBC Reindex", function()
        if spr.colorMode ~= ColorMode.RGB then
            spr:changeColorMode(ColorMode.RGB)
        end
        for _, layer in ipairs(spr.layers) do
            for _, cel in ipairs(layer.cels) do
                local newImg = cel.image:clone()
                indexer.indexImage(newImg, paletteLookup)
                cel.image = newImg
            end
        end
    end)
    app.refresh()
end

return indexer