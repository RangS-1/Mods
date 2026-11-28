-- A basic encounter script skeleton you can copy and modify for your own creations.

music = "battle" --Either OGG or WAV. Extension is added automatically. Uncomment for custom music.
encountertext = "Chara is [color:ff0000]Back" --Modify as necessary. It will only be read out in the action select screen.
nextwaves = {"bullettest_chaserorb"}
wavetimer = 4.0
arenasize = {155, 130}

autolinebreak = true

enemies = {
"Frisk"
}

enemypositions = {
{0, 0, true}
}

-- A custom list with attacks to choose from. Actual selection happens in EnemyDialogueEnding(). Put here in case you want to use it.
possible_attacks = {"attack1", "attack2", "attack3", "attack4", "attack5", "attack6",}

function EncounterStarting()
	Audio.Pause()
    enemies[1]["currentdialogue"] = {"[color:ff0000]Sans!", "Help!", "[noskip][func:battle][func:State, ACTIONSELECT][next]"}
    State("ENEMYDIALOGUE")
    Inventory.AddCustomItems({"G.Blaster", "Ketchup", "Bones"}, {1, 0, 1})
    Inventory.SetInventory({"G.Blaster", "Ketchup", "Bones"})
end	

function EnemyDialogueStarting()
    -- Good location for setting monster dialogue depending on how the battle is going.
end

function EnemyDialogueEnding()
    -- Good location to fill the 'nextwaves' table with the attacks you want to have simultaneously.
    nextwaves = { possible_attacks[math.random(#possible_attacks)] }
end

function DefenseEnding() --This built-in function fires after the defense round ends.
    encountertext = RandomEncounterText("Sans", "WHY?") --This built-in function gets a random encounter text from a random enemy.
end

function HandleSpare()
    State("ENEMYDIALOGUE")
end

function HandleItem(ItemID)
	if ItemID == "KETCHUP" then
	  Player.Heal(99)
	  BattleDialog({"You ate the [color:ff0000]KETCHUP", "You Recovered 99 HP"})
	elseif ItemID == "BONES" then
	  Inventory.SetAmount(10)
	  BattleDialog({"You Use a Bones"})  
	elseif ItemID == "G.BLASTER" then
	  Inventory.SetAmount(25)
	  BattleDialog({"You Use a [color:003cff]Gaster Blaster"})  
    end
end