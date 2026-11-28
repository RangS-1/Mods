-- A basic monster script skeleton you can copy and modify for your own creations.
comments = {"Spiders"}
commands = {"Heal", "Struggle"}
randomdialogue = {""}

sprite = "empty" --Always PNG. Extension is added automatically.
name = "MUFFET"
hp = 20000
atk = 88.88
def = 88.88 
xp = 120
gold = 450
check = "She's going to make you Quit\nUnderNet Addiction"
dialogbubble = "right" -- See documentation for what bubbles you have available.
canspare = false
cancheck = true

autolinebreak = true

-- Happens after the slash animation but before 
function HandleAttack(attackstatus)
    if attackstatus == -1 then
        -- player pressed fight but didn't press Z afterwards
    else
        -- player did actually attack
    end
end
 
-- This handles the commands; all-caps versions of the commands list you have above.
function HandleCustomCommand(command)
    if command == "HEAL" then
        currentdialogue = {""}
		BattleDialog({"Your HP was maxed out!"})
		Player.Heal(99)
	elseif command == "STRUGGLE" then
		currentdialogue = {""}
		BattleDialog({"You Struggle to escape the web.", "But Nothing Happened"})
    end
end