require"gasterblasters"
StartBlasters()
time = 0
Encounter.SetVar("wavetimer", 7)
bone = CreateProjectile("bone2", 240, -30)
bone1 = CreateProjectile("bonelr1", 0, 400)
bone2 = CreateProjectile("bonelr", 35, 800)
bone3 = CreateProjectile("bonelr", -35, -800)
bone4 = CreateProjectile("bonelr", 35, 1000)
bone5 = CreateProjectile("bonelr", -35, -1000)
bone6 = CreateProjectile("bonelr", 35, 1200)
bone7 = CreateProjectile("bonelr", -35, -1200)
bone8 = CreateProjectile("bonelr", 35, 1400)
bone9 = CreateProjectile("bonelr", -35, -1400)
bone10 = CreateProjectile("bonelr", 35, 1600)
bone11 = CreateProjectile("bonelr", -35, -1600)
bone12 = CreateProjectile("bonelr", 35, -1800)
bone13 = CreateProjectile("bonelr", -35, 1800)

function Update()
    bone.Move(-5, 0)
	bone1.Move(0, -5)
	bone2.Move(0, -5)
	bone3.Move(0, 5)
	bone4.Move(0, -5)
	bone5.Move(0, 5)
	bone6.Move(0, -5)
	bone7.Move(0, 5)
	bone8.Move(0, -5)
	bone9.Move(0, 5)
	bone10.Move(0, -5)
	bone11.Move(0, 5)
	bone12.Move(0, 5)
	bone13.Move(0, -5)
	if time == 50 then
		--Creates the blasters
		--Usage: CreateBlasters(xpos,ypos,arah,bentuk,ukuran,) Directions: 0 = pointing right, 1 = pointing down, 2 = pointing left, 3 = pointing up Shapes: 0 = regular 1 = small
		CreateBlaster(60,150,1,1,1,false)
		CreateBlaster(-60,150,1,1,1,false)
		Audio.PlaySound("blaster")
		time = 0
	end
	time = time + 1
	HandleBlasters()
end

function OnHit()
	Player.Hurt(2, 0.01)
end	