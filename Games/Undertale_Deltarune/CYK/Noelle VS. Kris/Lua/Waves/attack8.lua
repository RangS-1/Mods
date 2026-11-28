require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(125, 15)

wavetimer = 0
bullet = CreateProjectile("knifeD", 0, 120)
bullet1 = CreateProjectile("knifeD", 20, 190)
bullet2 = CreateProjectile("knifeD", -20, 190)
bullet3 = CreateProjectile("knifeL", 300, -55)
bullet4 = CreateProjectile("knifeR", -300, -55)
bullet5 = CreateProjectile("knifeD", 20, 260)
bullet6 = CreateProjectile("knifeD", -20, 260)
bullet7 = CreateProjectile("knifeD", 20, 330)
bullet8 = CreateProjectile("knifeD", -20, 330)
bullet9 = CreateProjectile("knifeD", 20, 400)
bullet10 = CreateProjectile("knifeD", -20, 400)
bullet11 = CreateProjectile("knifeD", 20, 470)
bullet12 = CreateProjectile("knifeD", -20, 470)
bullet13 = CreateProjectile("knifeD", 60, 540)
bullet14 = CreateProjectile("knifeD", -60, 540)
bullet15 = CreateProjectile("knifeD", 40, 610)
bullet16 = CreateProjectile("knifeD", -40, 610)
bullet17 = CreateProjectile("knifeD", 20, 680)
bullet18 = CreateProjectile("knifeD", -20, 680)
bullet19 = CreateProjectile("knifeU", 0, -1200)

function Update()
	if wavetimer < 60 then
		bullet.Move(0, -5)
		bullet1.Move(0, -5)
		bullet2.Move(0, -5)
		bullet3.Move(-1, 0)
		bullet4.Move(1, 0)
		bullet5.Move(0, -5)
		bullet6.Move(0, -5)
		bullet7.Move(0, -5)
		bullet8.Move(0, -5)
		bullet9.Move(0, -5)
		bullet10.Move(0, -5)
		bullet11.Move(0, -5)
		bullet12.Move(0, -5) ---pin
		bullet13.Move(0, -5)
		bullet14.Move(0, -5)
		bullet15.Move(0, -5)
		bullet16.Move(0, -5)
		bullet17.Move(0, -5)
		bullet18.Move(0, -5)
		bullet19.Move(0, 5)
	end
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY