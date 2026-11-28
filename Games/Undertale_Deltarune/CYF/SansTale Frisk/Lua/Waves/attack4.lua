wavetimer = 0
bullet = CreateProjectile("bulletrightup", -60, -60)
bullet1 = CreateProjectile("bulletrightdown", -60, 60)
bullet2 = CreateProjectile("bulletleftdown", 60, 60)
bullet3 = CreateProjectile("bulletleftup", 60, -60)
bullet4= CreateProjectile("bulletdown", 0, 300)
bullet5= CreateProjectile("bulletdown", -20, 300)
bullet6= CreateProjectile("bulletdown", 20, 300)
bullet7 = CreateProjectile("bulletleft", 600, 20)
bullet8 = CreateProjectile("bulletleft", 500, 0)
bullet9 = CreateProjectile("bulletleft", 600, -20)

function Update()
	if wavetimer < 60 then
		bullet4.Move(0, -4)
		bullet5.Move(0, -3)
		bullet6.Move(0, -3)
		bullet7.Move(-4, 0)
		bullet8.Move(-5, 0)
		bullet9.Move(-4, 0)
	end
	
end