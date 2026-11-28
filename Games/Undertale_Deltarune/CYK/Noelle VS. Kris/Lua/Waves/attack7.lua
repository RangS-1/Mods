require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(125, 125)

chasingbullet = CreateProjectile('knifeL', Arena.width/2, Arena.height/2)
chasingbullet.SetVar('xspeed', -3)
chasingbullet.SetVar('yspeed', 4)
chasingbullet.sprite.rotation = 0
bullet = CreateProjectile("knifeU", -60, -30)
bullet = CreateProjectile("knifeU", -60, 30)
spawntimer = 0
bullets = {}

function Update()
    spawntimer = spawntimer + 1
    if spawntimer%35 == 0 then
        local posx = -(Arena.width/2) + 8
        local posy = Player.y
        local bullet = CreateProjectile('knifeR',posx,posy)
		bullet.SetVar('velx',2.5)
        table.insert(bullets,bullet)
    end
	    if(spawntimer > 600) then
        EndWave()
    end

	for i=1,#bullets do
		local bullet = bullets[i]
		local newposx = bullet.x + (bullet.GetVar('velx'))

		if (bullet.x < -(Arena.width/2) + 8) then
			newposx = -(Arena.width/2) + 8 -- Lets it catch up when the arena shrinks down (when using the Check command w/ low spawn timer)
		end

		if (bullet.x > (Arena.width/2) - 8) then
			newposx = 650 -- Basically deletes the bullet when it hits the other side!
		end

		bullet.MoveTo(newposx, bullet.y)
	end
	spawntimer = spawntimer + 1
	chasingbullet.sprite.rotation = chasingbullet.sprite.rotation + 5
	local xspeed = chasingbullet.GetVar('xspeed') / 2
    local yspeed = chasingbullet.GetVar('yspeed') / 2
    chasingbullet.Move(xspeed,yspeed)
	if chasingbullet.x >= 65 then
	chasingbullet.SetVar('xspeed', -4)
	Audio.PlaySound("hammerhit",0.75)
	Misc.ShakeScreen(30,2,true)
	elseif chasingbullet.x <= -65 then
	chasingbullet.SetVar('xspeed', 4)
	Audio.PlaySound("hammerhit",0.75)
	Misc.ShakeScreen(30,2,true)
	elseif chasingbullet.y >= 65 then
	chasingbullet.SetVar('yspeed', -6)
	Audio.PlaySound("hammerhit",0.75)
	Misc.ShakeScreen(30,2,true)
	elseif chasingbullet.y <= -65 then
	chasingbullet.SetVar('yspeed', 6)
	Audio.PlaySound("hammerhit",0.75)
	Misc.ShakeScreen(30,2,true)
	end
	if (spawntimer == 600) then
	EndWave()
	end
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY