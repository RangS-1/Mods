require"gasterblasters"
Arena.Resize(130, 370)
Player.MoveTo(0, -50, true)
Encounter.SetVar("wavetimer", 7)
time = 0

StartBlasters()
wavetimer = 0
bullet = CreateProjectile("bonelr", -30, 0)
bullet = CreateProjectile("bonelrs", 50, 0)
bullet = CreateProjectile("bonelr", 30, 50)
bullet = CreateProjectile("bonelrs", -50, 50)
bullet = CreateProjectile("bonelr1", -20, 100)
bullet = CreateProjectile("bonelr", 50, 150)  
bullet = CreateProjectile("bonelr", -50, 150)
bullet = CreateProjectile("bonelr1", 30, 200)
bullet = CreateProjectile("bonelr1", -30, 250)

function Update()
	if time == 250 then
		CreateBlaster(-150,-160,0,1,1,false)
		CreateBlaster(-150,-120,0,1,1,false)
		CreateBlaster(-150,-80,0,1,1,false)
		CreateBlaster(-150,-40,0,1,1,false)
		CreateBlaster(-150,0,0,1,1,false)
		CreateBlaster(-150,40,0,1,1,false)
		CreateBlaster(-150,80,0,1,1,false)
		CreateBlaster(-150,120,0,1,1,false)
		Audio.PlaySound("blaster")
	end
	time = time + 1
	HandleBlasters()
end


function OnHit()
    Player.Hurt(2, 0.01)
end