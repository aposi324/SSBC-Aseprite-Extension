function apply_palette(image)
    local palImg = getPaletteImage(spr)
    if not palImg then return end

    if spr.colorMode ~= ColorMode.RGB then
        spr:changeColorMode(ColorMode.RGB)
    end

    app.transaction(function()
        for _, layer in ipairs(spr.layers) do
            for _, cel in ipairs(layer.cels) do
                local img = cel.image
                for it in img:pixels() do
                    local pixelValue = it()
                    local c = Color(pixelValue)
                    
                    if c.alpha > 0 then 
                        -- FIX: Ensure index is an integer and within palette bounds
                        local index = math.floor(c.red)
                        if index < palImg.width then 
                            it(palImg:getPixel(index, 0)) 
                        else
                            -- Optional: Paint magenta if index is out of bounds for debugging
                            -- it(app.pixelColor.rgba(255, 0, 255, 255))
                        end
                    end
                end
            end
        end
    end)
    app.refresh()
end