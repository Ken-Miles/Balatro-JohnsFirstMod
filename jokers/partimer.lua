SMODS.Joker { --weird
    key = "jfs_joker_partimer",
    config = { extra = { mult = 99, odds = 2 } },
    loc_txt = {
        ['name'] = 'Part Timer',
        ['text'] = {
            "A {C:green}joker{} that works {C:red}part-time{} ({C:attention}sometimes{}).",
            "Gives {C:mult}+#1#{} Mult on the last hand of each round.",
            "Has a {C:attention}#2# in #3#{} chance to {C:red}leave{} at the end of a round."
        },
        -- ['unlock'] = {
        --    'Unlocked by default.'
        -- }
    },
    loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.mult , G.GAME.probabilities.normal , self.config.extra.odds } }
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
    atlas = 'jfs_joker_partimer',
    pools = { ["jfs_joker_partimer"] = true },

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
		if context.joker_main and G.GAME.current_round.hands_left == 0 then
			return {
				message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.mult } },
				mult_mod = card.ability.extra.mult
			}
		end
		if context.end_of_round and context.game_over == false and not context.repetition and not context.blueprint then
			if pseudorandom('partimer') < G.GAME.probabilities.normal / self.config.extra.odds then -- not sure how card.ability.extra.odds is populated
				G.E_MANAGER:add_event(Event({
					func = function()
						play_sound('tarot1')
						card.T.r = -0.2 -- moves it a little?
						card:juice_up(0.3, 0.4) -- makes it bigger temporarily
						card.states.drag.is = true
						card.children.center.pinch.x = true
						G.E_MANAGER:add_event(Event({
							trigger = 'after',
							delay = 1,
							blockable = false,
							func = function()
								G.jokers:remove_card(card) -- deletes the card from the joker area
								card:remove()
								card = nil
								return true;
							end
						}))
						return true
					end
				}))
				return {
					message = 'Fuck you'
				}
			else
				return {
					message = "Fine i'll stream tonight"
				}
			end
		end
	end
}

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
    -- ignore slot limit when bought

    -- if card.config.center.key == "jfs_joker_partimer" then
    --     return true
    -- end
    return check_for_buy_space_ref(card)
end

local can_select_card_ref = G.FUNCS.can_select_card
G.FUNCS.can_select_card = function(e)
    if e.config.ref_table.config.center.key == "jfs_joker_partimer" then
        e.config.colour = G.C.GREEN
        e.config.button = "use_card"
    else
        can_select_card_ref(e)
    end
end
