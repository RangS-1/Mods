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
Arena.Resize(50, 100)
Player.MoveTo(50, 50, true)
Encounter.SetVar("wavetimer", 10.5)

wavetimer = 0
velx = 0
timeOffset = Time.time
state = -1
turn = false
alpha = 1
radvel = 0.5
timer = 0
bullet = CreateProjectile("bone2", 160, -53)
bullet1 = CreateProjectile("bone2", -160, -53)
bullet2 = CreateProjectile("bone0", 160, 25)
bullet3 = CreateProjectile("bone0", -160, 25)
bullet4 = CreateProjectile("bone0", 0, 160) --end
paps = CreateProjectile("bone0", -20, 225)
paps2 = CreateProjectile("bone0", 20, 225)
paps3 = CreateProjectile("bone0", 0, 290)
paps4 = CreateProjectile("bone0", -20, 350)
paps5 = CreateProjectile("bone0", 20, 350)
paps6 = CreateProjectile("bone0", 0, 415)
paps7 = CreateProjectile("bone0", -20, 470)
paps8 = CreateProjectile("bone0", 20, 470)
paps9 = CreateProjectile("bone0", 0, 535)
paps10 = CreateProjectile("bone0", -20, 600)
paps11 = CreateProjectile("bone0", 20, 600) --end
ouh = CreateProjectile("bone", 1150, -50)
ouh1 = CreateProjectile("bone", 1165, -50)
ouh2 = CreateProjectile("bone", 1180, -50)
ouh3 = CreateProjectile("bone2", 1165, 25) 
ouh4 = CreateProjectile("bone", -1150, -50)
ouh5 = CreateProjectile("bone", -1165, -50)
ouh6 = CreateProjectile("bone", -1180, -50)
ouh7 = CreateProjectile("bone2", -1165, 25) --end
ouh8 = CreateProjectile("bone", 1370, -50)
ouh9 = CreateProjectile("bone", 1385, -50)
ouh10 = CreateProjectile("bone", 1400, -50)
ouh11 = CreateProjectile("bone2", 1385, 25)
ouh12 = CreateProjectile("bone", -1370, -50)
ouh13 = CreateProjectile("bone", -1385, -50)
ouh14 = CreateProjectile("bone", -1400, -50)
ouh15 = CreateProjectile("bone2", -1385, 25) --end
ehm = CreateProjectile("bone", 1590, -50)
ehm1 = CreateProjectile("bone", 1605, -50)
ehm2 = CreateProjectile("bone", 1620, -50)
ehm3 = CreateProjectile("bone2", 1605, 25)
ehm4 = CreateProjectile("bone", -1590, -50)
ehm5 = CreateProjectile("bone", -1605, -50)
ehm6 = CreateProjectile("bone", -1620, -50)
ehm7 = CreateProjectile("bone2", -1605, 25) --end


function Update()
timer = timer + 1
spawntimer = spawntimer + 1
blue.HandleMovement()

	if wavetimer < 60 then
		bullet.Move(-3, 0)
		bullet1.Move(3, 0)
		bullet2.Move(-3, 0)
		bullet3.Move(3, 0)
		bullet4.Move(0, -2)
		paps.Move(0, -2)
		paps2.Move(0, -2)
		paps3.Move(0, -2)
		paps4.Move(0, -2)
		paps5.Move(0, -2) 
		paps6.Move(0, -2)
		paps7.Move(0, -2)
		paps8.Move(0, -2)
		paps9.Move(0, -2)
		paps10.Move(0, -2)
		paps11.Move(0, -2)
		ouh.Move(-3, 0)
		ouh1.Move(-3, 0)
		ouh2.Move(-3, 0)
		ouh3.Move(-3, 0)
		ouh4.Move(3, 0)
		ouh5.Move(3, 0)
		ouh6.Move(3, 0)
		ouh7.Move(3, 0)
		ouh8.Move(-3, 0)
		ouh9.Move(-3, 0)
		ouh10.Move(-3, 0)
		ouh11.Move(-3, 0)
		ouh12.Move(3, 0)
		ouh13.Move(3, 0)
		ouh14.Move(3, 0)
		ouh15.Move(3, 0)
		ehm.Move(-3, 0)
		ehm1.Move(-3, 0)
		ehm2.Move(-3, 0)
		ehm3.Move(-3, 0)
		ehm4.Move(3, 0)
		ehm5.Move(3, 0)
		ehm6.Move(3, 0)
		ehm7.Move(3, 0)
	end
end	

function OnHit()
    return 2 - math.random(1), 0.000000000000000000001
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY