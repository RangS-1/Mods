require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

require "gasterblasters"

Arena.Resize(55, 150)
Player.MoveTo(50, 50, true)
StartBlasters()
time = 0
Encounter.SetVar("wavetimer", 7.5)

wavetimer = 0
bullet = CreateProjectile("bone2", 160, -35)
bullet1 = CreateProjectile("bone2", -160, -35)
bullet2 = CreateProjectile("bone2", 160, 50)
bullet3 = CreateProjectile("bone2", -160, 50) --end1
bullet4 = CreateProjectile("bone2", 290, -15)
bullet5 = CreateProjectile("bone2", -290, -15)
bullet6 = CreateProjectile("bone2", 290, 70)
bullet7 = CreateProjectile("bone2", -290, 70) 
bullet8 = CreateProjectile("bone", 290, -60)
bullet9 = CreateProjectile("bone", -290, -60) --end2
bullet10 = CreateProjectile("bone2", 420, -55)
bullet11 = CreateProjectile("bone2", -420, -55)
bullet12 = CreateProjectile("bone2", 420, 30)
bullet13 = CreateProjectile("bone2", -420, 30) 
bullet14 = CreateProjectile("bone", 420, 75)
bullet15 = CreateProjectile("bone", -420, 75) --end2

function Update()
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
		bullet14.Move(-3, 0)
		bullet15.Move(3, 0)			
	end
	
	if time == 160 then
		--Creates the blasters
		--Usage: CreateBlasters(xpos,ypos,arah,bentuk,ukuran,) Arah: 0 = Mengarah ke kanan, 1 = Mengarah ke bawah, 2 = Mengarah ke kiri, 3 = Mengarah ke atas. Shapes: 0 = regular 1 = small
		CreateBlaster(-1150,70,1,1,1,false)
		CreateBlaster(-100,60,0,1,1,false)
		CreateBlaster(-1150,0,1,1,1,false)
		CreateBlaster(-100,0,0,1,1,false)	
		CreateBlaster(-1150,-70,1,1,1,false)
		CreateBlaster(-100,-60,0,1,1,false)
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