local config = require 'config.server'

-- Export used to show adaptive card to player during connection
-- The callback sends (true) if player accepts, (false) if declines.
---@note WAIT IS MANDATORY TO LOAD CARD
---@param name string
---@param deferrals table
---@param cb fun(accepted: boolean)
exports('PresentCard', function(name, deferrals, cb)
    Wait(1000)

    deferrals.presentCard(config.adaptivecard, function(data, _)
        if not data or data.action ~= 'accept' then
            deferrals.done(config.declinemessage)
            cb(false)
            return
        end

        cb(true)
    end)
end)