Encounter.SetVar("wavetimer", 1)
Arena.Resize(30, 150)
bullet = CreateProjectile("bonelr1", 0, 0)

function Update()
	bullet.Move(0, 5)
end

function OnHit()
	Player.Hurt(100)
end