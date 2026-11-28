wavetimer = 0
bullet = CreateProjectile("bulletup", 150, -15)
bullet2 = CreateProjectile("bulletup", 150, 30)
bullet3 = CreateProjectile("bulletleft", -50, 300)
bullet4 = CreateProjectile("bulletleft", 0, 300)
bullet5 = CreateProjectile("bulletleft", 50, -550)
bullet6 = CreateProjectile("bulletleft", 0, -550)
bullet7 = CreateProjectile("bulletright", -75, -55)
bullet7 = CreateProjectile("bulletright", -75, -40)
bullet7 = CreateProjectile("bulletright", -75, -25)
bullet7 = CreateProjectile("bulletright", -75, -10)
bullet7 = CreateProjectile("bulletright", -75, 5)
bullet7 = CreateProjectile("bulletright", -75, 20)
bullet7 = CreateProjectile("bulletright", -75, 35)

function Update()
	if wavetimer < 60 then
		bullet.Move(-2, 0)
		bullet2.Move(-2, 0)
		bullet3.Move(0, -4)
		bullet4.Move(0, -4)
		bullet5.Move(0, 4)
		bullet6.Move(0, 4)
	end
	
end