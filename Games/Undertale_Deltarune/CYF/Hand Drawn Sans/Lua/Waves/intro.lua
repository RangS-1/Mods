Arena.Resize(160, 120)
bullet = CreateProjectile("bone", 90, 0)

function Update()
	bullet.Move(-5, 0)
end	

function OnHit()
    Player.Hurt(2, 0.01)
end