Arena.Resize(130, 130)
Player.MoveTo(0, 0, true)
Encounter.SetVar("wavetimer", 4)

wavetimer = 0
bullet = CreateProjectile("bone2", 160, -30)
bullet2 = CreateProjectile("bone2", -160, 30)
bullet3 = CreateProjectile("bonelr", 30, 220)
bullet4 = CreateProjectile("bonelr", -30, -220)
bullet5 = CreateProjectile("bone2", 300, -30)
bullet6 = CreateProjectile("bone2", -300, 30)
bullet7 = CreateProjectile("bonelr", 30, 360)
bullet8 = CreateProjectile("bonelr", -30, -360)
bullet9 = CreateProjectile("bone2", 440, -30)
bullet10 = CreateProjectile("bone2", -440, 30)
bullet11 = CreateProjectile("bonelr", 30, 500)
bullet12 = CreateProjectile("bonelr", -30, -500)

function Update()
	if wavetimer < 60 then
		bullet.Move(-3, 0)
		bullet2.Move(3, 0)
		bullet3.Move(0, -3)
		bullet4.Move(0, 3)
		bullet5.Move(-3, 0)
		bullet6.Move(3, 0)
		bullet7.Move(0, -3)
		bullet8.Move(0, 3)
		bullet9.Move(-3, 0)
		bullet10.Move(3, 0)
		bullet11.Move(0, -3)
		bullet12.Move(0, 3)
	end
end	

function OnHit()
    Player.Hurt(2, 0.01)
end