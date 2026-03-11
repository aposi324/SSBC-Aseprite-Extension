local utils = {}

function utils.getPaletteImage(sprite)
    if not sprite or #sprite.filename == 0 then return nil end
        local fs = app.fs
        local dir = fs.filePath(sprite.filename)
        local folderName = fs.fileName(dir)
        
        local paths = {
            fs.joinPath(dir, "palette.png"),
            fs.joinPath(dir, "..", "fighterPrePal", folderName, "palette.png")
        }

        for _, p in ipairs(paths) do
            if fs.isFile(p) then
                return Image{ fromFile=p }
            end
        end
    return nil
end

-- Checks for the SSBC signature: Top-left pixel must be (0, 0, 0, 255)
function utils.isSSBCIndexed(spr)
    if not spr or #spr.layers == 0 then return false end
    local cel = spr.layers[1].cels[1]
    if not cel then return false end
    
    local pxl = Color(cel.image:getPixel(0, 0))
    return pxl.red == 0 and pxl.green == 0 and pxl.blue == 0 and pxl.alpha == 255
end

function utils.getUniqueColorCount(img)
    local colors = {}
    local count = 0
    for it in img:pixels() do
        local pxl = it()
        if not colors[pxl] then
            colors[pxl] = true
            count = count + 1
        end
        -- Optimization: Break early if we exceed the limit
        if count >= 500 then return 501 end
    end
    return count
end

return utils