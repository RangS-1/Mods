--RangS Basic Encounter
comments = {"sans look scared", "sans it's your creator now"}
commands = {}
randomdialogue = {"HEHE"}

sprite = "empty"
name = "Sans"
hp = 500000
atk = 1
def = 9
check = "The easiest enemy.\nBut he is your Creator."
dialogbubble = "rightwide" -- See documentation for what bubbles you have available.
canspare = false
cancheck = true
battle = 1
voice = "v_sans"
font = "sans"

function hp1()
	Player.maxhp = 1
end

function hp50()
	Player.maxhp = 50
	Player.heal(50)
end

function normal()
	SetGlobal("facial_expression", 1)
end

function badtime()
	SetGlobal("facial_expression", 2)
end

function zzz()
	SetGlobal("facial_expression", 3)
end

function funny()
	SetGlobal("facial_expression", 4)
end

function wink()
	SetGlobal("facial_expression", 5)
end

function tired()
	SetGlobal("facial_expression", 6)
end

function shock()
	SetGlobal("facial_expression", 7)
end

function funnytired()
	SetGlobal("facial_expression", 8)
end

function excited()
	SetGlobal("facial_expression", 9)
end

function excitedbuttired()
	SetGlobal("facial_expression", 10)
end

function torso()
	SetGlobal("facial_expression", 11)
end

function uh()
	SetGlobal("facial_expression", 12)
end

function nuh()
	SetGlobal("facial_expression", 13)
end

function badtimered()
	SetGlobal("facial_expression", 14)
end

function LaunchMusic()
    Audio.Unpause()
end

function HandleAttack(attackstatus)
    if attackstatus == -1 then
    else
	end
	if battle == 1 then
		Encounter.SetVar("nextwaves", {"intro"})
		currentdialogue = {"[noskip]AHHAAAAA", "[noskip][func:funny]Finally You wake up"}
	elseif battle == 2 then
		flee = true
		Encounter.SetVar("nextwaves", {"intro"})
		currentdialogue = {"[noskip][func:normal]hey", "[noskip][func:excited]don't be rude,[w:10] i'm not want to kill you"}
	elseif battle == 3 then
		Encounter.SetVar("nextwaves", {"intro"})
		currentdialogue = {"[noskip][func:funny]do you think i'm like other sans?", "[noskip][func:wink]Only have 1 HP huh?"}
	elseif battle == 4 then
		Encounter.SetVar("nextwaves", {"intro"})
		currentdialogue = {"[func:zzz]do you can stop attacking me!", "If you not!, you will suffer"}
	elseif battle == 5 then
		Encounter.SetVar("nextwaves", {"Sr"})
		currentdialogue = {"Fine then", "[noskip][func:badtime]You're gonna have a [func:LaunchMusic][color:ff0000]BAD TIME"}
	elseif battle == 6 then
		Encounter.SetVar("nextwaves", {"frk"})
		currentdialogue = {"[func:zzz]Did you think you can defeat me easily", "[func:badtime]I'm not Weak"}
	elseif battle == 7 then
		Encounter.SetVar("nextwaves", {"cm"})
		currentdialogue = {"[func:zzz]You know in this AU, [w:10]every monster can change a code of this world"}
	elseif battle == 8 then
		Encounter.SetVar("nextwaves", {"Sr"})
		currentdialogue = {"[func:wink]Don't Believe?", "[func:nuh][noskip]Look at this[func:hp1]", "[func:funny]Really cool huh[func:torso]"}
	elseif battle == 9 then
		Encounter.SetVar("nextwaves", {"ezz"})
		currentdialogue = {"[func:nuh]Huh?, [w:10][func:uh]that's not fair?", "[noskip][func:zzz]Fine then[func:hp50]"}
	elseif battle == 10 then
		Encounter.SetVar("nextwaves", {"pzl"})
		currentdialogue = {"[func:torso]That attack is more not fair Right?", "[func:badtime]How about this puzzle"}
	elseif battle == 11 then
		Encounter.SetVar("nextwaves", {"kvn1"})
		currentdialogue = {"[func:shock]Wait", "[func:funny]Why i'm fight like papyrus"}
		Player.atk = 100
	elseif battle == 12 then
		Encounter.SetVar("nextwaves", {"cm"})
		currentdialogue = {"Woah,[w:10] Your attack increased"}	
		Player.atk = 1000
	elseif battle == 13 then
		Encounter.SetVar("nextwaves", {"kvn5"})
		currentdialogue = {"[func:shock]Hey stop it"}	
		Player.atk = 10000
	elseif battle == 14 then
		Encounter.SetVar("nextwaves", {"ezz"})
		currentdialogue = {"[func:badtime]you make me angry now"}	
		Player.atk = 100000
	elseif battle == 15 then
		Encounter.SetVar("nextwaves", {"outro"})
		currentdialogue = {"[func:zzz]You give me no choice", "[func:badtimered]Take this you little crap"}	
	end
	battle = battle + 1
end

function HandleCustomCommand(command)
end