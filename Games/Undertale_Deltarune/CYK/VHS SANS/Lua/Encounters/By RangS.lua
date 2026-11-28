require "Libraries/CYK/Util" -- NEEDED FOR CYK TO RUN

encountertext = "[func:SetFaceSprite,Monsters.vhs sans.normal][color:ff0000][voice:v_sans]YOU WILL NEVER LEAVE" -- Modify as necessary. It will only be read out in the action select screen.

wavetimer = 4
arenasize = { 155, 130 }
arenapos = { 320, 200 }  -- Position of the middle of the bottom of the arena at the start of the next wave.

-- List of Players. Each Player added here must have a script with the same name in the mod's Lua/Players folder.
players = { "Chara" }
-- Position of each Player on the screen. It is made of tables with two values.
-- Each table contains an x value and a y value. These values move the bottom left corner of each Player's sprite.
playerpositions = {
    { 60, 250 },
    { 60, 250 }
}

-- List of enemies. Each enemy added here must have a script with the same name in the mod's Lua/Monsters folder.
enemies = { "vhs sans" }
-- Position of each enemy on the screen. It is made of tables with two values.
-- Each table contains an x value and a y value. These values move the bottom left corner of each enemy's sprite.
enemypositions = {
    { 500, 260 },
}

-- unescape = false -- Uncomment me to remove the pesky QUITTING text when trying to exit the encounter!

-- CYK's debug level:
-- 0- = No warning
-- 1  = Important warnings
-- 2  = All warnings
-- 3+ = All debug messages
CYKDebugLevel = 0

-- A custom list with attacks to choose from. Actual selection happens in EnemyDialogueEnding(). Put here in case you want to use it.
possible_attacks = { "bonez", "dt ap", "frk", "rtf", "sfp", "TS gb", "ut icb", "utcs", "dt ap 2" }
nextwaves = { "bullettest_bouncy" }

-- Function called at the very beginning of the encounter.
function EncounterStarting()
    -- Set the player's inventory up here!
	PreloadAnimations = true
	Inventory.AddCustomItem("Chocolate"   , "It's From your MOM", 0, "Player")
	Inventory.AddCustomItem("Memory"   , "Asriel [color:ff0000]:)", 0, "Player")
	Inventory.AddCustomItem("Memory"   , "Asriel [color:ff0000]:)", 0, "Player")
	Inventory.AddCustomItem("L.Hero"   , "A True Hero", 0, "Player")
	Inventory.AddCustomItem("L.Hero"   , "A True Hero", 0, "Player")
	Inventory.AddCustomItem("NoHit"   , "Really?", 0, "Player")
    Inventory.SetInventory({ "Chocolate", "Memory", "Memory", "L.Hero", "L.Hero", "L.Hero", "NoHit" })
end

function HandleItem(user, targets, itemID, itemData)
	if itemID == "Chocolate" then
        targets[1].Heal(99)
		BattleDialog({"You ate the Chocolate.[w:10]\nDo You Remember Something?[w:10]\nYou recovered 99 HP!"})
	elseif itemID == "Memory" then
		targets[1].Heal(45)
		BattleDialog({"You Use Memory.[w:10]\nAsriel[w:10]\nLook At Me", "You recovered 45 HP"})
	elseif itemID == "L.Hero" then
		targets[1].Heal(40)
		BattleDialog({"You Ate a Legendary Hero", "You recovered 45 HP"})
	elseif itemID == "NoHit" then
		targets[1].Heal(-91)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		BattleDialog({"Ouch\n[w:10]You Really [effect:shake][color:ff0000]Pro Player Huh?", "Your HP was Decreased"})		
	end
end
	
-- Function called after the enemies have spoken, before entering a wave
function EnemyDialogueEnding()
    -- Good location for setting the wave which is going to be used in the next enemy attack
    nextwaves = { possible_attacks[math.random(1, #possible_attacks)] }
end	

-- Function called after the defense round ends
function DefenseEnding()
    encountertext = RandomEncounterText()
end

require "Libraries/CYK/CYKPreProcessing"  -- NEEDED FOR CYK TO RUN