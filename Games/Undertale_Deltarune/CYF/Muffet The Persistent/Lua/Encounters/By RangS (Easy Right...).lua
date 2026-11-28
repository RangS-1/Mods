-- Normal Mode =)
music = "Oversave-Tale Muffet Theme"
encountertext = "[color:d535d9]Spider Dance"
nextwaves = {"Frs"}
wavetimer = 12.0
arenasize = {155, 130}
enemies = {
"Muffet"
}

enemypositions = {
{0,80}
}

deathtext = {
"[waitall:2]Buy Something or Give up Kid",
"[waitall:2]Chara\n[w:15]Stay Fr... determined"
}

possible_attacks = {"EHH", "Fdy Be Like", "Final be Like", "Frs", "Hmn", "Krm", "Ouh", "RRH", "U OR"}

function EncounterStarting()
   	Player.name = "Chara"
	Player.lv = 11
	Player.hp = 60
	Player.atk = 999
	require "Animations/enemyanim"
end
	
function Update()
	AnimateEnemy()
end	

function EnemyDialogueStarting()
end

function EnemyDialogueEnding()
	nextwaves = { possible_attacks[math.random(#possible_attacks)] }
end	

function DefenseEnding()
end

function HandleSpare()
     State("ENEMYDIALOGUE")
end

function HandleItem(ItemID)
end