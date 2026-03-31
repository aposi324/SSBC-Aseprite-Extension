-- Add the extension folder to the search path
local extensionPath = app.fs.filePath(debug.getinfo(1).source:sub(2))
package.path = extensionPath .. "/?.lua;" .. package.path

-- Import your modules
local utils = require("modules/utils")
local indexer = require("modules/indexer")
local paletteSyncer = require("modules/palette-syncer")
local errorChecker = require("modules/error-checker")
local metalConverter = require("modules/metal-converter")

function init(plugin)
    -- Create the SSBC top-level menu
    plugin:newMenuGroup{
        id="ssbc_menu",
        title="SSBC",
        group="file_scripts"
    }

    -- COMMANDS
    plugin:newCommand{
        id="SSBCForceSync",
        title="Sync Palette",
        group="ssbc_menu",
        onclick=function()
            if app.activeSprite then paletteSyncer.syncPalette(app.activeSprite) end
        end
    }

    plugin:newCommand{
        id="SSBCApplyIndexing",
        title="Apply Indexing",
        group="ssbc_menu",
        onclick=function()
            if app.activeSprite then indexer.reindexSprite(app.activeSprite) end
        end
    }

    plugin:newCommand{
        id="SSBCErrorCheck",
        title="Palette Error Check",
        group="ssbc_menu",
        onclick=function()
            if app.activeSprite then errorChecker.checkForPaletteErrors(app.activeSprite) end
        end
    }

    plugin:newCommand{
    id="SSBCConvertToMetal",
    title="Convert to Metal Palette",
    group="ssbc_menu",
    onclick=function()
        if app.activeSprite then 
            metalConverter.convertToMetal(app.activeSprite) 
        end
    end
}
end

function exit(plugin)
end


    -- AUTOMATION HOOKS
    --local suppressEvents = false

    -- app.events:on('aftercommand', function(ev)
    --     if suppressEvents then return end
    --     if ev.name == "OpenFile" then
    --         local spr = app.activeSprite

    --         if spr and isSSBCIndexed(spr) then 
    --             suppressEvents = true
    --             syncPalette(spr) 
    --             suppressEvents = false
    --         end
    --     end
    -- end)

    -- app.events:on('beforecommand', function(ev)
    --     if suppressEvents then return end
    --     if ev.name == "SaveFile" or ev.name == "SaveFileAs" or ev.name == "SaveFileCopyAs" then
    --         local spr = app.activeSprite
    --         if spr then
    --             suppressEvents = true
    --             reindexSprite(spr)
    --             suppressEvents = false
    --         end
    --     end
    -- end)



