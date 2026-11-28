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
    spawntimer = spawntimer-1
    CreateDonutProjectile("purplesoul/donutbullet", 3, 1, 5, "purplesoul/donutbulletsquish")	--("sprite", Muncul dari mana, String/Line, Kecepatan)
	CreateCroissantProjectile("purplesoul/croissantr", 2, 3)
	CreateCroissantProjectile("purplesoul/croissantr", 2, 1)
	CreateDonutProjectile("purplesoul/donutbullet", 1, 1, 3, "purplesoul/donutbulletsquish")
	CreateDonutProjectile("purplesoul/donutbullet", 1, 3, 2, "purplesoul/donutbulletsquish")
	CreateSpiderProjectile("purplesoul/spiderbullet", 2, 2, 3)
	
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