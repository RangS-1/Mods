--Example of all the bullets
--Not really an actual wave, more like a showcase

spawntimer = 0

--Purple soul things
require "Libraries/purplesoul"
CreatePurpleSoulArena()

function Update()
  spawntimer = spawntimer + Time.dt
  PurpleSoul()
  
	if spawntimer > 1 then
    spawntimer = spawntimer - 1
    --("sprite", Muncul dari mana, String/Line, Kecepatan)
	CreateSpiderProjectile("purplesoul/spiderbullet", 1, 1, 3)
	CreateSpiderProjectile("purplesoul/spiderbullet", 1, 2, 3)
	CreateSpiderProjectile("purplesoul/spiderbullet", 2, 3, 6)
	CreateSpiderProjectile("purplesoul/spiderbullet", 2, 2, 6)
	end
	
  SpiderProjectileController()
  
  DonutProjectileController()
  
  CroissantProjectileController()
end

function OnHit(bullet)
  if bullet.GetVar("deadly") then
    Player.hurt(16)
  end
end 