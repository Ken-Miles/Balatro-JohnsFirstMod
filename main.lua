local NFS = require("nativefs")
to_big = to_big or function(a) return a end
lenient_bignum = lenient_bignum or function(a) return a end


-- Atlas

SMODS.Atlas({
    key = "modicon", 
    path = "ModIcon.png", 
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "jfs_joker_sporkme",
    path = "sporkme.png",
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "jfs_joker_partimer",
    path = "partimer.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})


-- jokers

local jokerIndexList = {1,2} -- increment based on how many joker files you have

local function load_jokers_folder()
    local mod_path = SMODS.current_mod.path
    local jokers_path = mod_path .. "/jokers"
    local files = NFS.getDirectoryItemsInfo(jokers_path)
    for i = 1, #jokerIndexList do
        local file_name = files[jokerIndexList[i]].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("jokers/" .. file_name))()
        end
    end
end

local function load_vanilla_file()
    assert(SMODS.load_file("ModdedVanilla.lua"))()
end


load_jokers_folder()

load_vanilla_file()

-- items

SMODS.ObjectType({
    key = "jfs_jokers",
    cards = {
        ["jfs_joker_sporkme"] = true, -- add your joker key here
        ["jfs_joker_partimer"] = true
    },
})

SMODS.current_mod.optional_features = function()
    return {
        cardareas = {} 
    }
end
