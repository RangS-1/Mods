wavetimer = 0
bullet = CreateProjectile("bulletup", -75, -50)
bullet = CreateProjectile("bulletup", -60, -50)
bullet = CreateProjectile("bulletup", -45, -50)
bullet = CreateProjectile("bulletup", -30, -50)
bullet = CreateProjectile("bulletup", -15, -50)
bullet = CreateProjectile("bulletup", 0, -50)
bullet = CreateProjectile("bulletup", 15, -50)
bullet = CreateProjectile("bulletup", 30, -50)
bullet = CreateProjectile("bulletup", 45, -50)
bullet = CreateProjectile("bulletup", 60, -50)
bullet = CreateProjectile("bulletup", 75, -50)
bullet = CreateProjectile("bulletdown", -75, 50)
bullet = CreateProjectile("bulletdown", -60, 50)
bullet = CreateProjectile("bulletdown", -45, 50)
bullet = CreateProjectile("bulletdown", -30, 50)
bullet = CreateProjectile("bulletdown", -15, 50)
bullet = CreateProjectile("bulletdown", 0, 50)
bullet = CreateProjectile("bulletdown", 15, 50)
bullet = CreateProjectile("bulletdown", 30, 50)
bullet = CreateProjectile("bulletdown", 45, 50)
bullet = CreateProjectile("bulletdown", 60, 50)
bullet = CreateProjectile("bulletdown", 75, 50)
bullet2 = CreateProjectile("bulletleft", 200, 10)
bullet3 = CreateProjectile("bulletright", -400, -10)

function Update()
	if wavetimer < 60 then
		bullet2.Move(-4, 0)
		bullet3.Move(4, 0)
	end
	
end