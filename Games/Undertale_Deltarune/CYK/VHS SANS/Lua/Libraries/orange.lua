movingdir = nil

function ActiveOrange()
	Player.SetControlOverride(true)
	Player.sprite.color = {252, 166, 0)
end

function UpdateOrange()
	if Input.Up == 1 then
		movingdir = "up"
	end
	
	if Input.Down == 1 then
		movingdir = "down"
	end
	
	if Input.Left == 1 then
		movingdir = "left"
	end
	
	if Input.right == 1 then
		movingdir = "right"
	end
	
	if movingdir == "up" then
		Player.Move(0, 2)
	end
	
	if movingdir == "down" then
		Player.Move(0, 2)
	end
	
	if movingdir == "right" then
		Player.Move(2, 0)
	end
	
	if movingdir == "left" then
		Player.Move(-2, 0)
	end
end

function EndOrangeWave
	EndWave()
end	