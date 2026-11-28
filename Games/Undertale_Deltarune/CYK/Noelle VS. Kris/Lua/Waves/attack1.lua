require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(60, 30)
wavetimer = 0
bullet = CreateProjectile("knifeL", 50, -60)
bullet = CreateProjectile("knifeL", 50, -40)
bullet = CreateProjectile("knifeR", -50, -60)
bullet = CreateProjectile("knifeR", -50, -40)
bullet1 = CreateProjectile("knifeD", 10, 90)
bullet2 = CreateProjectile("knifeD", -10, 210)
bullet3 = CreateProjectile("knifeD", 10, 330)
bullet4 = CreateProjectile("knifeD", -10, 450)
bullet5 = CreateProjectile("knifeD", 10, 570)
bullet6 = CreateProjectile("knifeD", -10, 690)
bullet7 = CreateProjectile("knifeD", 10, 810)
bullet8 = CreateProjectile("knifeL", 1120, -60)
bullet9 = CreateProjectile("knifeR", -1020, -40)

function Update()
	if wavetimer < 60 then
		bullet1.Move(0, -5)
		bullet2.Move(0, -5)
		bullet3.Move(0, -5)
		bullet4.Move(0, -5)
		bullet5.Move(0, -5)
		bullet6.Move(0, -5)
		bullet7.Move(0, -5)
		bullet8.Move(-5, 0)
		bullet9.Move(5, 0)
	end	
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY