require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

require "gasterblasters"
blue = require "blueX"



blue.TurnBlue(true)
blue.WaveStart()
blue.InAir = true
Player.sprite.color = {0.0 , 0.2 , 1.7}
Player.sprite.rotation = 0
spawntimer = 0
bullets = {}
Arena.Resize(100, 100)
Player.MoveTo(50, 50, true)
Encounter.SetVar("wavetimer", 8)

wavetimer = 0
velx = 0
timeOffset = Time.time
state = -1
turn = false
alpha = 1
radvel = 0.5
timer = 0 
pew1 = CreateProjectile("bone0", 150, -55) --undertale icebound references
pew2 = CreateProjectile("bone1", 210, -55) 
pew3 = CreateProjectile("bone2", 270, -55)
pew4 = CreateProjectile("bone2", 90, 0)
pew6 = CreateProjectile("bone0", -630, -55) 
pew7 = CreateProjectile("bone1", -690, -55) 
pew8 = CreateProjectile("bone2", -750, -55)
pew9 = CreateProjectile("bone2", -570, 0)
rrl = CreateProjectile("bone2", 0, 1300) --Facing Demons references
rrl2 = CreateProjectile("bone2", 40, 1300)
rrl3 = CreateProjectile("bone2", 80, 1300)
rrl4 = CreateProjectile("bone2", -40, 1300)
rrl5 = CreateProjectile("bone2", -80, 1300)
rrl6 = CreateProjectile("bone2", 20, -1700)
rrl7 = CreateProjectile("bone2", 60, -1700)
rrl8 = CreateProjectile("bone2", 100, -1700)
rrl9 = CreateProjectile("bone2", -20, -1700)
rrl10 = CreateProjectile("bone2", -60, -1700)
sanb = CreateProjectile("bone", 4000, 0) --Sans Fight references
sanb1 = CreateProjectile("bone", 4000, -50)
sanb2 = CreateProjectile("bone", 4000, 50)
sanb3 = CreateProjectile("bone", -4500, 0) 
sanb4 = CreateProjectile("bone", -4500, -50)
sanb5 = CreateProjectile("bone", -4500, 50)

function Update()
timer = timer + 1
spawntimer = spawntimer + 1
blue.HandleMovement()

	if wavetimer < 60 then
		pew1.Move(-3, 0)
		pew2.Move(-3, 0)
		pew3.Move(-3, 0)
		pew4.Move(-3, 0)
		pew6.Move(3, 0)
		pew7.Move(3, 0)
		pew8.Move(3, 0)
		pew9.Move(3, 0)
		rrl.Move(0, -5)
		rrl2.Move(0, -5)
		rrl3.Move(0, -5)
		rrl4.Move(0, -5)
		rrl5.Move(0, -5)
		rrl6.Move(0, 5)
		rrl7.Move(0, 5)
		rrl8.Move(0, 5)
		rrl9.Move(0, 5)
		rrl10.Move(0, 5)
		sanb.Move(-10, 0)
		sanb1.Move(-10, 0)
		sanb2.Move(-10, 0)
		sanb3.Move(10, 0)
		sanb4.Move(10, 0)
		sanb5.Move(10, 0)
	end
end	
	
function OnHit()
    return 2 - math.random(1), 0.000000000000000000001
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY