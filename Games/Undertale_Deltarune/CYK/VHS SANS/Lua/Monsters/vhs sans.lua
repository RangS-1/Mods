return function(newENV)
_ENV = newENV
----- DO NOT MODIFY ABOVE -----

-- A basic Enemy Entity script skeleton you can copy and modify for your own creations.
comments = { "[color:ff0000][voice:v_sans][func:SetFaceSprite,Monsters.vhs sans.normal]NOW I'M VERY ANGRY", "[func:SetFaceSprite,Monsters.vhs sans.normal][color:ff0000][voice:v_sans]THIS IS ALL YOUR FAULT" }
commands = { "Check", "DETERMINATION", }
randomdialogue = { "[voice:v_sans]NO ONE CAN HELP YOU NOW", "[voice:v_sans]...", "[voice:v_sans]...", "[voice:v_sans]..." }

AddAct("Check", "", 0)
AddAct("DETERMINATION", "", 0)

name = "[color:ff0000]VHS SANS"
hp = 3100
atk = 10
def = 2
dialogbubble = "DRBubble" -- See documentation for what bubbles you have available.
canspare = false
check = "[voice:v_sans]IT'S YOUR FAULT."

-- CYK variables
mag = 9001            -- MAGIC stat of the enemy
targetType = "single" -- Specifies how many (or which) target(s) this enemy's bullets will target

-- Check the "Special Variables" page of the documentation to learn how to modify this mess
animations = {
    Hurt      = { { 0 },                                           1     , { next = "Idle" } },
    Idle      = { { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12 }, 1.32 / 15, { }               },
}

-- Triggered when a Player attacks (or misses) this enemy in the ATTACKING state
function HandleAttack(attacker, attackstatus)
    if attackstatus == -1 then
        -- Player pressed fight but didn't press Z afterwards
    else
        -- Player did actually attack
    end
end

-- Triggered when a Player uses an Act on this enemy.
-- You don't need an all-caps version of the act commands here.
function HandleCustomCommand(user, command)
    local text = { "" }
    if command == "Check" then
        BattleDialog({ name .. " - " .. atk .. " ATK " .. def .. " DEF\n" .. check, "[color:ff0000]TEXT WAS ERASED" })
	end
end

function Dust()
	sprite.Dust()
end

function OnDeath()
	Dust()
	BattleDialog({ "[color:ff0000][effect:shake]TEXT WAS ERASED", "[color:ff0000][effect:shake]XXXXXXXXXXXXXXXX" })
end
----- DO NOT MODIFY BELOW -----
end