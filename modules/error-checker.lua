local errorChecker = {}
local utils = require("modules/utils")
local indexer = require("modules/indexer")

function errorChecker.checkForPaletteErrors(spr)
    local palImg = utils.getPaletteImage(spr)
    if not palImg then 
        app.alert("No palette found to check against.")
        return 
    end

    local paletteLookup = indexer.buildPaletteLookup(palImg)
    local errorFound = false

    app.transaction("SSBC Error Check", function()
        -- Create or find the errors layer
        local errorLayer = nil
        for _, layer in ipairs(spr.layers) do
            if layer.name == "errors" then
                errorLayer = layer
                break
            end
        end

        if not errorLayer then
            errorLayer = spr:newLayer()
            errorLayer.name = "errors"
        end

        for _, layer in ipairs(spr.layers) do
            -- Don't check the error layer itself
            if layer.name ~= "errors" then
                for _, cel in ipairs(layer.cels) do
                    local img = cel.image
                    -- Create a blank image for the error markers
                    local errorImg = Image(img.width, img.height)
                    local celErrorFound = false

                    for it in img:pixels() do
                        local pixel = it()
                        local c = Color(pixel)

                        if c.alpha > 0 then
                            local key = c.red * 65536 + c.green * 256 + c.blue
                            if not paletteLookup[key] then
                                -- Mark with Magenta
                                errorImg:drawPixel(it.x, it.y, Color{ r=255, g=0, b=255, a=255 })
                                errorFound = true
                                celErrorFound = true
                            end
                        end
                    end

                    if celErrorFound then
                        spr:newCel(errorLayer, cel.frameNumber, errorImg, cel.position)
                    end
                end
            end
        end
    end)

    if errorFound then
        app.alert("Palette errors found! Check the 'errors' layer (magenta pixels).")
    else
        app.alert("No palette errors found.")
    end
    app.refresh()
end

return errorChecker