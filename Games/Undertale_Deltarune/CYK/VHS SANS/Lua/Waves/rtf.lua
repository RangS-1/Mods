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
Encounter.SetVar("wavetimer", 6)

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
bullet4 = CreateProjectile("bone", 300, -53)
bullet5 = CreateProjectile("bone", -300, -53)  --end
bullet6 = CreateProjectile("bone0",500, -53) --down
bullet7 = CreateProjectile("bone0", 560, -53)
bullet8 = CreateProjectile("bone0", 620, -53)
bullet9 = CreateProjectile("bone0", 680, -53)
bullet10 = CreateProjectile("bone0", 740, -53)
bullet11 = CreateProjectile("bone0", 800, -53)
uh1 = CreateProjectile("bone0", -500, 30) --up
uh2 = CreateProjectile("bone0", -560, 30)
uh3 = CreateProjectile("bone0", -620, 30)
uh4 = CreateProjectile("bone0", -680, 30)
uh5 = CreateProjectile("bone0", -740, 30)
uh6 = CreateProjectile("bone0", -800, 30)
again = CreateProjectile("bone2", 1000, -53)
again1 = CreateProjectile("bone2", -1000, -53)
again2 = CreateProjectile("bone0", 1000, 25)
again3 = CreateProjectile("bone0", -1000, 25)

function Update()
timer = timer + 1
spawntimer = spawntimer + 1
blue.HandleMovement()

	if wavetimer < 60 then
		bullet.Move(-3, 0)
		bullet1.Move(3, 0)
		bullet2.Move(-3, 0)
		bullet3.Move(3, 0)
		bullet4.Move(-3, 0)
		bullet5.Move(3, 0)
		bullet6.Move(-3, 0)
		bullet7.Move(-3, 0)
		bullet8.Move(-3, 0)
		bullet9.Move(-3, 0)
		bullet10.Move(-3, 0)
		bullet11.Move(-3, 0)
		uh1.move(3, 0)
		uh2.move(3, 0)
		uh3.move(3, 0)
		uh4.move(3, 0)
		uh5.move(3, 0)
		uh6.move(3, 0)
		again.Move(-3, 0)
		again1.Move(3, 0)
		again2.Move(-3, 0)
		again3.Move(3, 0)
	end
end	

function OnHit()
    return 2 - math.random(1), 0.000000000000000000001
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY