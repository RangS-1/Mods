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
StartBlasters()
time = 0
Encounter.SetVar("wavetimer", 4)

wavetimer = 0
velx = 0
timeOffset = Time.time
state = -1
turn = false
alpha = 1
radvel = 0.5
timer = 0
bullet = CreateProjectile("bone0", 90, -53)
bullet1 = CreateProjectile("bone0", -90, -53)
bullet2 = CreateProjectile("bone2", 160, 3)
bullet3 = CreateProjectile("bone2", -160, 3)  --end
bullet4 = CreateProjectile("bone0", 230, -53)
bullet5 = CreateProjectile("bone0", -230, -53)
bullet6 = CreateProjectile("bone2", 300, 3)
bullet7 = CreateProjectile("bone2", -300, 3) --end
bullet8 = CreateProjectile("bone0", 370, -53)
bullet9 = CreateProjectile("bone0", -370, -53)
bullet10 = CreateProjectile("bone2", 440, 3)
bullet11 = CreateProjectile("bone2", -440, 3) --end
bullet12 = CreateProjectile("bone0", 510, -53)
bullet13 = CreateProjectile("bone0", -510, -53)
bullet16 = CreateProjectile("bone2", -580, 3)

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
		bullet7.Move(3, 0)
		bullet8.Move(-3, 0)
		bullet9.Move(3, 0)
		bullet10.Move(-3, 0)
		bullet11.Move(3, 0)
		bullet12.Move(-3, 0)
		bullet13.Move(3, 0)
		bullet16.Move(0, 5)
	end
	
	if time == 140 then
		--Creates the blasters
		--Usage: CreateBlasters(xpos,ypos,arah,bentuk,ukuran,) Arah: 0 = Mengarah ke kanan, 1 = Mengarah ke bawah, 2 = Mengarah ke kiri, 3 = Mengarah ke atas. Shapes: 0 = regular 1 = small
		CreateBlaster(0,0,1,1,1,false)
		CreateBlaster(-150,-35,0,1,1,false)
		CreateBlaster(150,35,0,1,1,false)
		Audio.PlaySound("blaster")
		time = 0
	end
	time = time + 1
	--Moves and fires the blasters. Must be used in all blaster scripts.
	HandleBlasters()
end	

function OnHit()
    return 2 - math.random(1), 0.000000000000000000001
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY