SMODS.Joker { --sporkme
    key = "jfs_joker_sporkme",
    config = {
        extra = {
            mult = 15000,
            -- Xmult = 1.5
            -- chips = 5000
            -- chip_mod = 1.2
            -- odds = 5 -- 1 in 5 chance
        }
    },
    
    loc_txt = {
        ['name'] = 'Spork Me',
        ['text'] = {
            "A test joker with custom effects I'm working on.",
            "The current effect is {C:mult}+#1#{} Mult."
        },
        -- ['unlock'] = {
        --    'Unlocked by default.'
        -- }
    },
    loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.mult } }
	end,

    pos = {
        x = 0,
        y = 0
    },
    display_size = {
        w = 71 * 1,
        h = 95 * 1
    },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,   -- able to be copied
    eternal_compat = true,     -- able to be eternal
    perishable_compat = false, -- able to be perishable
    unlocked = true,           -- by default
    discovered = true,         -- already discovered
    atlas = 'jfs_joker_sporkme',
    pools = { ["jfs_joker_sporkme"] = true },

    set_ability = function(self, card, initial)
        --card:set_eternal(true) -- Eternal (can't be sold/destroyed)
        --card:add_sticker('rental', true) -- Rental (-$3 per round)

        -- force edition (will always spawn with this edition)
        --card:set_edition("e_foil", true) -- Foil Edition (+50 chips)
        --card:set_edition("e_holographic", true) -- Holographic Edition (+10 Mult)
        --card:set_edition("e_polychrome", true) -- Polychrome Edition (X1.5 Mult)
        --card:set_edition("e_negative", true) -- Negative Edition (doesn't take a joker slot)
    end,

    calculate = function(self, card, context)
        -- Tests if context.joker_main == true.
        -- joker_main is a SMODS specific thing, and is where the effects of jokers that just give +stuff in the joker area area triggered, like Joker giving +Mult, Cavendish giving XMult, and Bull giving +Chips.
        if context.joker_main then
            -- Tells the joker what to do. In this case, it pulls the value of mult from the config, and tells the joker to use that variable as the "mult_mod".
            return {
                mult_mod = card.ability.extra.mult,
                -- This is a localize function. Localize looks through the localization files, and translates it. It ensures your mod is able to be translated. I've left it out in most cases for clarity reasons, but this one is required, because it has a variable.
                -- This specifically looks in the localization table for the 'variable' category, specifically under 'v_dictionary' in 'localization/en-us.lua', and searches that table for 'a_mult', which is short for add mult.
                -- In the localization file, a_mult = "+#1#". Like with loc_vars, the vars in this message variable replace the #1#.
                message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.mult } }
                -- Without this, the mult will stil be added, but it'll just show as a blank red square that doesn't have any text.
            }
        end
    end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    -- ignore slot limit when bought

    -- if card.config.center.key == "jfs_joker_sporkme" then
    --     return true
    -- end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    if e.config.ref_table.config.center.key == "jfs_joker_sporkme" then
        e.config.colour = G.C.GREEN
        e.config.button = "use_card"
    else
        can_select_card_ref(e)
    end
end
