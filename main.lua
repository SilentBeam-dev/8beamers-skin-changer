-- 8bladi x Kimbladi Skin Changer (Universal Version)
-- Works on PC + Mobile | Ronix / Fluxus / Delta / Synapse / Arceus X

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local Styles = {
    ["Venom"] = {Shirt = 11668919548, Pants = 11668920863},
    ["Spiderman"] = {Shirt = 6822983649, Pants = 6822984555},
}

local function getChar()
    return player.Character or player.CharacterAdded:Wait()
end

local function applyStyle(style)
    local data = Styles[style]
    if not data then return end
    local char = getChar()
    for _,v in ipairs(char:GetChildren
