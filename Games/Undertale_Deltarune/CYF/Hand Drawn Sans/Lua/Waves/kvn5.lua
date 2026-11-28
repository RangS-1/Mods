Arena.Resize(90, 90)
wavetimer = 0
bullet = CreateProjectile("bonelr", 280, -20)
bullet1 = CreateProjectile("bonelr", -280, -20)
bullet2 = CreateProjectile("bone0", 0, 280)
bullet3 = CreateProjectile("bone0", 0, -280) ----pin
bullet4 = CreateProjectile("bone0", 40, -20)
bullet5 = CreateProjectile("bone0", -40, -20)
bullet6 = CreateProjectile("bonelr", 0, 20)
bullet7 = CreateProjectile("bonelr", 0, -60) ----pin
bullet8 = CreateProjectile("bonelr", 580, 0)
bullet9 = CreateProjectile("bonelr", -580, -40)
bullet10 = CreateProjectile("bone0", 20, 580)
bullet11 = CreateProjectile("bone0", -20, -580)

function Update()
	if wavetimer < 60 then
		bullet.Move(-5, 0)
		bullet1.Move(5, 0)
		bullet2.Move(0, -5)
		bullet3.Move(0, 5)
		bullet8.Move(-5, 0)
		bullet9.Move(5, 0)
		bullet10.Move(0, -5)
		bullet11.Move(0, 5)
	end
end

function OnHit()
	Player.Hurt(2, 0.01)
end