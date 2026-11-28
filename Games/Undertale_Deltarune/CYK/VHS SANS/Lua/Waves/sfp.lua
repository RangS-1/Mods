require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY
blue = require "blueX"

blue.dir = "up"
blue.TurnBlue(true)
blue.WaveStart()
blue.InAir = true
Player.sprite.color = {0.0 , 0.2 , 1.7}
Player.sprite.rotation = 180
spawntimer = 0
bullets = {}
Arena.Resize(250, 100)
Player.MoveTo(50, 50, true)
Encounter.SetVar("wavetimer", 11.5)

wavetimer = 0
velx = 0
timeOffset = Time.time
state = -1
turn = false
alpha = 1
radvel = 0.5
timer = 0
bullet = CreateProjectile("bone0", 200, 15)
bullet1 = CreateProjectile("bone0", 260, 15)
bullet2 = CreateProjectile("bone0", 320, 15)
bullet3 = CreateProjectile("bone0", 380, 15)
bullet4 = CreateProjectile("bone0", 440, 15)
bullet5 = CreateProjectile("bone0", 500, 15)
bullet6 = CreateProjectile("bone0", 500, -55) --end
bullet7 = CreateProjectile("bone0", 560, 15)
bullet8 = CreateProjectile("bone0", 620, 15)
bullet9 = CreateProjectile("bone0", 680, 15)
bullet10 = CreateProjectile("bone0", 740, 15)
bullet11 = CreateProjectile("bone0", 800, 15)
bullet12 = CreateProjectile("bone0", 860, 15)
bullet13 = CreateProjectile("bone0", 860, -55)
pew = CreateProjectile("bone0", 920, 15)
pew1 = CreateProjectile("bone0", 980, 15)
pew2 = CreateProjectile("bone0", 1040, 15)
pew3 = CreateProjectile("bone0", 1100, 15)
pew4 = CreateProjectile("bone0", 1160, 15)
pew5 = CreateProjectile("bone0", 1220, 15)
pew6 = CreateProjectile("bone0", 1220, -55)

function Update()
timer = timer + 1
spawntimer = spawntimer + 1
blue.HandleMovement()

	if wavetimer < 60 then
		bullet.Move(-2, 0)
		bullet1.Move(-2, 0)
		bullet2.Move(-2, 0)
		bullet3.Move(-2, 0)
		bullet4.Move(-2, 0)
		bullet5.Move(-2, 0)
		bullet6.Move(-2, 0)
		bullet7.Move(-2, 0)
		bullet8.Move(-2, 0)
		bullet9.Move(-2, 0)
		bullet10.Move(-2, 0)
		bullet11.Move(-2, 0)
		bullet12.Move(-2, 0)
		bullet13.Move(-2, 0)
		pew.Move(-2, 0)
		pew1.Move(-2, 0)
		pew2.Move(-2, 0)
		pew3.Move(-2, 0)
		pew4.Move(-2, 0)
		pew5.Move(-2, 0)
		pew6.Move(-2, 0)
	end
end	

function OnHit()
    return 2 - math.random(1), 0.000000000000000000001
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY