--RangS Basic Project --Modify as necessary. It will only be read out in the action select screen.
encountertext = "What in the world is this?"
wavetimer = 3
music = "Altertale"
nextwaves = {"new"}
deathmusic = "GameOver"
enemypositions = {{0, 0}}
autolinebreak = true
charaname = CreateSprite("Chara")
charaname.MoveTo(999, 999)
battle = 0
flee = false

SetGlobal("facial_expression", 1)

enemies = {"sans"}

deathtext = {
"[voice:v_sans][waitall:2]See?",
"[voice:v_sans][waitall:2]After i can change yur code",
"[voice:v_sans][waitall:2]You can't defeat me :V"
}

function EncounterStarting()
	Audio.Pause()
    -- If you want to change the game state immediately, this is the place.
	require "Animations/sans_anim" -- retrieve dialogue first, for readability
    -- If you want to change the game state immediately, this is the place.
	Player.name = "Chara"
	Player.lv = 20
	Player.hp = 99
	Player.atk = 12
	Player.maxhp = 99
	Inventory.AddCustomItems({"B.Pie", "L.Hero", "L.Hero", "S.Piece", "S.Piece", "No Hit"}, {0, 0, 0, 0, 0, 0})
	Inventory.SetInventory({"B.Pie", "L.Hero", "L.Hero", "S.Piece", "S.Piece", "No Hit"})
end

function flee()
	if flee == true then
		currentdialogue = {"Where are you Going?", "you can't go awayy from your problem"}
	end
end

function Update()
	Animate()
end

function EnemyDialogueStarting()
    -- Good location for setting monster dialogue depending on how the battle is going.
end

function EnemyDialogueEnding()
    -- Good location to fill the 'nextwaves' table with the attacks you want to have simultaneously.
    -- This example line below takes a random attack from 'possible_attacks'.
    --nextwaves = {possible_attacks[math.random(1, #possible_attacks)]}
end

function DefenseEnding() --This built-in function fires after the defense round ends. --This built-in function gets a random encounter text from a random enemy.
	encountertext = RandomEncounterText()
end

function HandleSpare()
    State("ENEMYDIALOGUE")
	Player.Hurt(9999)
end

function HandleItem(ItemID)
	if ItemID == "L.HERO" then
		Player.Heal(40)
		BattleDialog({"You ate the Legendary Hero", "You Recovered 40 HP"})
	elseif ItemID == "B.PIE" then
		Player.lv = 20
		Player.name = "RangS"
		Player.maxhp = 99
		Player.Heal(99)
		BattleDialog({"You ate the Pie", "You Recovered 99 HP"})
	elseif ItemID == "S.PIECE" then
		Player.Heal(45)
		BattleDialog({"You ate the Snowman Piece", "You Recovered 45 HP"})  
	elseif ItemID == "NO HIT" then
		Player.Hurt(Player.hp)
		charaname.MoveTo(66, 70)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		Inventory.RemoveItem(1)
		BattleDialog({"[effect:shake][color:ff0000]EEEEEEEEEHHHHHHHHHHH", "[color:ff0000]You Use NO HIT", "[color:ff0000]WHY?"})
    	end
end