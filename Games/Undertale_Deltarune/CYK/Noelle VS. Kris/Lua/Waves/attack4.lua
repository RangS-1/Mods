require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY
Arena.Resize(120, 200)
spawntimer = 0
bullets = {}

function Update()
    spawntimer = spawntimer + 1
    if spawntimer%20 == 0 then
        local posx = -(Arena.width/2) + 8
        local posy = Player.y
        local bullet = CreateProjectile('knifeR',posx,posy)
		bullet.SetVar('velx',0.1*math.random(15,25))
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
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY