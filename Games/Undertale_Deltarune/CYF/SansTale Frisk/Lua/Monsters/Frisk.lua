-- A basic monster script skeleton you can copy and modify for your own creations.
comments = {"Chara sharpeness his knife."}
commands = {"Discourage", "Nothing"}
randomdialogue = {"[color:ff0000]Give Up", "[color:00c000]Help"}

sprite = "poseur" --Always PNG.
name = "The Human"
hp = 500
atk = 99
def = 1
check = "Filled with [color:ff0000]DETERMINATION"
dialogbubble = "right" -- See documentation for what bubbles you have available.
canspare = false
cancheck = true
xp = 0
gold = 99

discouragecounter = 0

function battle()
    Audio.Unpause()
end

-- Happens after the slash animation but before 
function HandleAttack(attackstatus)
    if attackstatus == -10 then
        -- player pressed fight but didn't press Z afterwards
    else
        -- player did actually attack
    end
end
 
-- This handles the commands; all-caps versions of the commands list you have above.
function HandleCustomCommand(command)
    if command == "NOTHING" then
		currentdialogue = {"[color:ff0000]..."}
		BattleDialog({"You Doing Nothing", "JUST FOR [color:00c000]FUN :-v"})
	elseif command == "DISCOURAGE" then	
		if discouragecounter == 0 then
			currentdialogue = {"[color:ff0000]Don't hear him Frisk"}
			BattleDialog({"You try to discourage the human by telling them to give up"})
		elseif discouragecounter == 1 then
			currentdialogue = {"[color:ff0000]He can't hear you Now"}
			BattleDialog({"You say Frisk it's my Friend"})
		else
			currentdialogue = {"[color:ff0000]No Way"}
			BattleDialog({"you tried to give him a heart locket", "he remember something"})
			canspare = true	
		end	
		
		discouragecounter = discouragecounter + 1
	end
end	