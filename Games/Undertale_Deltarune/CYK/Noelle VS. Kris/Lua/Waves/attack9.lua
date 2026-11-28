require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(115, 100)

chasingbullet = CreateProjectile('knifeL', Arena.width/2, Arena.height/2)
chasingbullet.SetVar('xspeed', -3)
chasingbullet.SetVar('yspeed', 4)
chasingbullet.sprite.rotation = 0
downbullets = {}
upbullets = {}
spawntimer = 0
attack_start = Time.time
soundplay = false
bullets = {}
posx = 23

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

	-- Duration is the same as wavetimer.
	local dur = Time.time - attack_start 

	if(spawntimer % 25 == 0) and dur < 10.0 then -- Only spawn spears if duration/wavetimer is less than 8.0.
		local upbullet = CreateProjectile('knifeU', -posx + (math.random(5)-2)*posx, -Arena.height+32)
		upbullet.SetVar('firing', 60)
		upbullet.SetVar('fired', 0)
		upbullet.sprite.alpha = 0
		table.insert(upbullets, upbullet)
		Audio.PlaySound('spawn')
	elseif(spawntimer % 25 == 0) and dur < 10.0 then
		local upbullet = CreateProjectile('knifeU', -posx + (math.random(5)-2)*posx, -Arena.height+32)
		upbullet.SetVar('firing', 60)
		upbullet.SetVar('fired', 0)
		upbullet.sprite.alpha = 0
		table.insert(upbullets, upbullet)
		Audio.PlaySound('spawn')
	end
	    if(spawntimer > 600) then
        EndWave()
    end

	if (spawntimer % 25 == 0) and dur < 10.0 then
		local downbullet = CreateProjectile('knifeD', -posx + (math.random(5)-2)*posx, -Arena.height+164)
		downbullet.SetVar('firing', 60)
		downbullet.SetVar('fired', 0)
		downbullet.sprite.alpha = 0
		table.insert(downbullets, downbullet)
		Audio.PlaySound('spawn')
	elseif(spawntimer % 25 == 0) and dur < 10.0 then
		local downbullet = CreateProjectile('knifeD', -posx + (math.random(5)-2)*posx, -Arena.height+164)
		downbullet.SetVar('firing', 60)
		downbullet.SetVar('fired', 0)
		downbullet.sprite.alpha = 0
		table.insert(downbullets, downbullet)
		Audio.PlaySound('spawn')
	end

	for i=1, #upbullets do
		local upbullet = upbullets[i]
		if upbullet.isactive then
			local firing = upbullet.GetVar('firing')
			if firing <= 0 then -- Firing is decreased every frame as a "countdown" to the time for the spear to be actually fired.
				if upbullet.GetVar('fired') == 0 then
					upbullet.SetVar('yvel', 5)
					Audio.PlaySound('pierce')
					upbullet.SetVar('fired', 1)
				end

				upbullet.MoveTo(upbullet.x, upbullet.y+5) -- Fires spear once countdown is 0.

				if upbullet.y > 15 then
					upbullet.MoveTo(upbullet.x, upbullet.y) -- Stops spear.
					upbullet.sprite.alpha = upbullet.sprite.alpha - 2/40*Time.mult -- Fades out spear.
				end
			else
				upbullet.SetVar('firing', firing-1)
				upbullet.MoveTo(upbullet.x, math.min(upbullet.y+0.3, -Arena.height+32+10)) -- Spawn-in animation.
				upbullet.sprite.alpha = upbullet.sprite.alpha + 0.05
			end
		end
	end

	for i=1, #downbullets do
		local downbullet = downbullets[i]
		if downbullet.isactive then
			local firing = downbullet.GetVar('firing')
			if firing <= 0 then
				if downbullet.GetVar('fired') == 0 then
					downbullet.SetVar('yvel', -5)
					Audio.PlaySound('pierce')
					downbullet.SetVar('fired', 1)
				end

				downbullet.MoveTo(downbullet.x, downbullet.y-5) -- Fires spear once countdown is 0.

				if downbullet.y < -15 then
					downbullet.MoveTo(downbullet.x, downbullet.y) -- Stops spear.
					downbullet.sprite.alpha = downbullet.sprite.alpha - 2/40*Time.mult -- Fades out spear.
				end
			else
				downbullet.SetVar('firing', firing-1)
				downbullet.MoveTo(downbullet.x, math.max(downbullet.y-0.3, -Arena.height+164-10)) -- Spawn-in animation.
				downbullet.sprite.alpha = downbullet.sprite.alpha + 0.05
			end
		end
	end
end

function OnHit(bullet)
        return 12
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY