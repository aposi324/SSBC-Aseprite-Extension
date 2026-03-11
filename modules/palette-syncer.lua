local paletteSyncer = {}
local utils = require("modules/utils")

function paletteSyncer.applyPaletteToImage(img, palImg)
    for it in img:pixels() do
        local pixelValue = it()
        local c = Color(pixelValue)
        
        if c.alpha > 0 then 
            local index = math.floor(c.red)
            if index < palImg.width then 
                it(palImg:getPixel(index, 0)) 
            end
        end
    end
end

function paletteSyncer.syncPalette(spr)
    if not utils.isSSBCIndexed(spr) then return end
    local palImg = utils.getPaletteImage(spr)
    if not palImg then return end

    app.transaction("SSBC Sync", function()
        if spr.colorMode ~= ColorMode.RGB then
            spr:changeColorMode(ColorMode.RGB)
        end
        for _, layer in ipairs(spr.layers) do
            for _, cel in ipairs(layer.cels) do
                local newImg = cel.image:clone()
                paletteSyncer.applyPaletteToImage(newImg, palImg)
                cel.image = newImg
            end
        end
    end)
    app.refresh()
end

return paletteSyncer