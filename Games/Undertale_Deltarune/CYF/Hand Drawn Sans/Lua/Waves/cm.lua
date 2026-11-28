blue = require "blueX"
require"gasterblasters"
blue.TurnBlue(true)
blue.WaveStart()
blue.InAir = true
Player.sprite.color = {0.0 , 0.2 , 1.7}
Player.sprite.rotation = 0
spawntimer = 0
bullets = {}
Arena.Resize(160, 120)
Player.MoveTo(0, -50, true)
Encounter.SetVar("wavetimer", 12)

wavetimer = 0
velx = 0
timeOffset = Time.time
state = -1
turn = false
alpha = 1
radvel = 0.5
timer = 0
bullet = CreateProjectile("bone", 90, 40)
bullet1 = CreateProjectile("bone2", 90, -40)
bullet2 = CreateProjectile("bone", 150, 40)
bullet3 = CreateProjectile("bone2", 150, -40)
bullet4 = CreateProjectile("bone", 210, 40)
bullet5 = CreateProjectile("bone2", 210, -40)
bullet6 = CreateProjectile("bone", 270, 40)
bullet7 = CreateProjectile("bone2", 270, -40)
bullet8 = CreateProjectile("bone", 330, 40)
bullet9 = CreateProjectile("bone2", 330, -40)
bullet10 = CreateProjectile("bone", 390, 40)
bullet11 = CreateProjectile("bone2", 390, -40)
bullet12 = CreateProjectile("bone", 450, 40)
bullet13 = CreateProjectile("bone2", 450, -40)
bullet14 = CreateProjectile("bone", 510, 40)
bullet15 = CreateProjectile("bone2", 510, -40)
bullet16 = CreateProjectile("bone", 570, 40)
bullet17 = CreateProjectile("bone2", 570, -40)
bullet18 = CreateProjectile("bone", 630, 40)
bullet19 = CreateProjectile("bone2", 630, -40)

function Update()
timer = timer + 1
spawntimer = spawntimer + 1
blue.HandleMovement()

	if wavetimer < 60 then
		bullet.Move(-1, 0)
		bullet1.Move(-1, 0)
		bullet2.Move(-1, 0)
		bullet3.Move(-1, 0)
		bullet4.Move(-1, 0)
		bullet5.Move(-1, 0)
		bullet6.Move(-1, 0)
		bullet7.Move(-1, 0)
		bullet8.Move(-1, 0)
		bullet9.Move(-1, 0)
		bullet10.Move(-1, 0)
		bullet11.Move(-1, 0)
		bullet12.Move(-1, 0)
		bullet13.Move(-1, 0)
		bullet14.Move(-1, 0)
		bullet15.Move(-1, 0)
		bullet16.Move(-1, 0)
		bullet17.Move(-1, 0)
		bullet18.Move(-1, 0)
		bullet19.Move(-1, 0)
	end
end	

function OnHit()
    Player.Hurt(2, 0.01)
end