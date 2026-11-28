wavetimer = 0
bullet = CreateProjectile("bulletleft", 60, 200)
bullet2 = CreateProjectile("bulletright", -60, 200)
bullet3 = CreateProjectile("bulletdown", 0, 300)
bullet4 = CreateProjectile("bulletleft", 60, -600)
bullet5 = CreateProjectile("bulletright", -60, -600)
bullet6 = CreateProjectile("bulletup", 0, -500)
bullet7 = CreateProjectile("bulletleft", 950, 60)
bullet8 = CreateProjectile("bulletright", -950, 60)
bullet9 = CreateProjectile("bulletleft", 950, -60)
bullet10 = CreateProjectile("bulletright", -950, -60)

function Update()
	if wavetimer < 60 then
		bullet.Move(0, -3)
		bullet2.Move(0, -3)
		bullet3.Move(0, -3)
		bullet4.Move(0, 3)
		bullet5.Move(0, 3)
		bullet6.Move(0, 3)
		bullet7.Move(-4, 0)
		bullet8.Move(4, 0)
		bullet9.Move(-4, 0)
		bullet10.Move(4, 0)
	end
	
end