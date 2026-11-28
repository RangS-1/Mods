wavetimer = 0
bullet = CreateProjectile("bulletrightO", -120, 0)
bullet1 = CreateProjectile("bulletleftO", 120, 0)
bullet2 = CreateProjectile("bulletdown", 300, -15)
bullet3 = CreateProjectile("bulletup", 300, 15)
bullet4 = CreateProjectile("bulletup", 450, -45)
bullet5 = CreateProjectile("bulletdown", 450, 45)
bullet6 = CreateProjectile("bulletup", 750, -45)
bullet7 = CreateProjectile("bulletdown", 750, 45)
bullet8 = CreateProjectile("bulletup", 600, 15)
bullet9 = CreateProjectile("bulletdown", 600, -15)

function Update()
	if wavetimer < 60 then
		bullet.Move(1, 0)
		bullet1.Move(-1, 0)
		bullet2.Move(-5, 0)
		bullet3.Move(-5, 0)
		bullet4.Move(-5, 0)
		bullet5.Move(-5, 0)
		bullet6.Move(-5, 0)
		bullet7.Move(-5, 0)
		bullet8.Move(-5, 0)
		bullet9.Move(-5, 0)
    end
end

function OnHit(bullet, bullet1)
	if not Player.isMoving then
        Player.Hurt(20)
    end
end