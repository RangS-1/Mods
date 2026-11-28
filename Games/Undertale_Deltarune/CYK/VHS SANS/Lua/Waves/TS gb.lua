require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

require "gasterblasters"

Arena.Resize(120, 90)
StartBlasters()
time = 0
Encounter.SetVar("wavetimer", 15)

wavetimer = 0
bullet = CreateProjectile("bone2", 99999, -53)
bullet1 = CreateProjectile("bone2", 90, 25)
bullet2 = CreateProjectile("bone2", 190, -53)
bullet3 = CreateProjectile("bone2", 290, 25)
bullet4 = CreateProjectile("bone2", 390, -53)
bullet5 = CreateProjectile("bone2", 490, 25)
bullet6 = CreateProjectile("bone2", 590, -53)
bullet7 = CreateProjectile("bone2", 690, 25)
bullet8 = CreateProjectile("bone2", 790, -53)

function Update()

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
	end
	
	if time == 50 then
		--Creates the blasters
		--Usage: CreateBlasters(xpos,ypos,arah,bentuk,ukuran,) Arah: 0 = Mengarah ke kanan, 1 = Mengarah ke bawah, 2 = Mengarah ke kiri, 3 = Mengarah ke atas. Shapes: 0 = regular 1 = small
		CreateBlaster(-1111111,150,1,1,1,false)
		CreateBlaster(-150,Player.y,0,1,1,false)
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