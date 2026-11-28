require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(125, 125)
wavetimer = 0
knife0 = CreateProjectile('KnifeR', -100, 0)
knife1 = CreateProjectile('KnifeR', -200, 25)
knife2 = CreateProjectile('KnifeR', -300, -25)
knife3 = CreateProjectile('KnifeR', -400, 50)
knife4 = CreateProjectile('KnifeR', -500, -50)
knife5 = CreateProjectile('KnifeR', -600, 15)
knife6 = CreateProjectile('KnifeR', -700, -25)
knife7 = CreateProjectile('KnifeR', -800, 50)
knife8 = CreateProjectile('KnifeR', -900, -50)
knife9 = CreateProjectile('KnifeR', -1000, 0)
knife10 = CreateProjectile('KnifeR', -1100, 25)
knife11 = CreateProjectile('KnifeR', -1100, -50)
knife12 = CreateProjectile('KnifeR', -800, -20)

function Update()
	if wavetimer < 60 then
		knife0.Move(7, 0)
		knife1.Move(7, 0)
		knife2.Move(7, 0)
		knife3.Move(7, 0)
		knife4.Move(7, 0)
		knife5.Move(7, 0)
		knife6.Move(7, 0)
		knife7.Move(7, 0)
		knife8.Move(7, 0)
		knife9.Move(7, 0)   
		knife10.Move(7, 0)
		knife11.Move(7, 0)
		knife12.Move(7, 0)
	end
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY