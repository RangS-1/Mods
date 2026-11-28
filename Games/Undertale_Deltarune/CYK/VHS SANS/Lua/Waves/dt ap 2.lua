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
Arena.Resize(160, 100)
Player.MoveTo(50, 50, true)
Encounter.SetVar("wavetimer", 6)
StartBlasters()
time = 0

wavetimer = 0
velx = 0
timeOffset = Time.time
state = -1
turn = false
alpha = 1
radvel = 0.5
timer = 0
r = CreateProjectile("bone", 60, -60)
r1 = CreateProjectile("bone", 120, -60)
r2 = CreateProjectile("bone1", -130, -50)
r3 = CreateProjectile("bone2", -145, -43)
r4 = CreateProjectile("bone", -130, 20)
r5 = CreateProjectile("bone1", -140, 30)
r6 = CreateProjectile("bone", -180, -60)
r7 = CreateProjectile("bone", -240, -60)


function Update()
timer = timer + 1
spawntimer = spawntimer + 1
blue.HandleMovement()

	if wavetimer < 60 then
		r.Move(-2, 0)
		r1.Move(-2, 0)
		r2.Move(2, 0)
		r3.Move(2, 0)
		r4.Move(2, 0)
		r5.Move(2, 0)
		r6.Move(2, 0)
		r7.Move(2, 0)
	end
		if time == 120 then
		--Creates the blasters
		--Usage: CreateBlasters(xpos,ypos,arah,bentuk,ukuran,) Arah: 0 = Mengarah ke kanan, 1 = Mengarah ke bawah, 2 = Mengarah ke kiri, 3 = Mengarah ke atas. Shapes: 0 = regular 1 = small
		CreateBlaster(Player.x,150,1,1,1,false)
		CreateBlaster(Player.x,-11110,1,1,1,false)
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