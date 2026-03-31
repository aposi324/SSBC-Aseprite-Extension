local metalConverter = {}

local function smoothstep(edge0, edge1, x)
    local t = math.max(0.0, math.min(1.0, (x - edge0) / (edge1 - edge0)))
    return t * t * (3.0 - 2.0 * t)
end

local function lerp(a, b, t)
    return a + (b - a) * t
end

function metalConverter.applyMetalLogic(r, g, b)
    -- Normalize to 0.0 - 1.0
    r, g, b = r / 255.0, g / 255.0, b / 255.0

    local luma = (r * 0.299) + (g * 0.587) + (b * 0.114)

    -- High-Contrast metallic Curve
    local m_val = smoothstep(0.2, 0.8, luma)
    m_val = m_val ^ 0.8

    -- Mix logic
    local mr, mg, mb
    if m_val < 0.4 then
        local t = m_val * 2.5
        mr = lerp(0.1,  0.4,  t)
        mg = lerp(0.05, 0.4,  t)
        mb = lerp(0.2,  0.55, t)
    else
        local t = (m_val - 0.4) * 1.66
        mr = lerp(0.4,  0.80, t)
        mg = lerp(0.4,  0.80, t)
        mb = lerp(0.55, 0.90, t)
    end

    -- Add specular glint
    local spec = (m_val ^ 10.0) * 0.25
    mr, mg, mb = mr + spec, mg + spec, mb + spec

    -- Clamp to 0-255 range and return
    local clamp = function(v) return math.max(0, math.min(255, math.floor(v * 255 + 0.5))) end
    return clamp(mr), clamp(mg), clamp(mb)
end

function metalConverter.convertToMetal(sprite)
    if not sprite then return end

    app.transaction("Convert to Metal", function()
        if sprite.colorMode ~= ColorMode.RGB then
            app.activeSprite = sprite
            app.command.ChangePixelFormat{ format="rgb", dithering="none" }
        end

        for _, cel in ipairs(sprite.cels) do
            local newImg = cel.image:clone()
            
            for it in newImg:pixels() do
                local v = it()
                local a = app.pixelColor.rgbaA(v)
                if a > 0 then
                    local r = app.pixelColor.rgbaR(v)
                    local g = app.pixelColor.rgbaG(v)
                    local b = app.pixelColor.rgbaB(v)
                    
                    local nr, ng, nb = metalConverter.applyMetalLogic(r, g, b)
                    it(app.pixelColor.rgba(nr, ng, nb, a))
                end
            end
            
            cel.image = newImg
        end
    end)
    app.refresh()
end

return metalConverter