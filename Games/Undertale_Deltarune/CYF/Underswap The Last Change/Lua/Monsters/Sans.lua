-- A basic monster script skeleton you can copy and modify for your own creations.
comments = {"Mweh Heh Heh"}
commands = {""}
randomdialogue = {}

sprite = "sans" --Always PNG. Extension is added automatically.
name = "Sans"
hp = 1
atk = 1
def = 1
check = "Mweh Heh Heh"
dialogbubble = "left" -- See documentation for what bubbles you have available.
canspare = true
cancheck = false
betral = false

currentdialogue = ({"[noskip][voice:v_sans]Mweh Heh Heh!",
"[noskip][voice:v_sans]So you come Huh?!",
"[noskip][voice:v_sans]Did you think You Can",
"[noskip][voice:v_sans]Defeat Me!",
"[noskip][voice:v_sans]You Better Think Again!",
"[noskip][voice:v_sans]Dodge This.",
"[noskip][voice:v_sans]And You Can Defeat Me",
})

 function OnDeath()
	Audio.Stop()
	if betral == false then
	currentdialogue = {"[noskip][voice:v_sans]Ouch",
	"[noskip][waitall:2][voice:v_sans]You Really Defeat Me",
	"[noskip][waitall:2][voice:v_sans]Why?",
	"[noskip][waitall:2][voice:v_sans]I think We'll be a Friend[func:That Was Hurt Kid]"
	}
	end
	State("ENEMYDIALOGUE")
end

-- Happens after the slash animation but before the shaking and hit sound.
function HandleAttack(attackstatus)
    if attackstatus == -1 then
        -- player pressed fight but didn't press Z afterwards
    else
        -- player did actually attack
    end
end
 
-- This handles the commands; all-caps versions of the commands list you have above.
function HandleCustomCommand(command)
end