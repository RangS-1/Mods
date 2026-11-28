head = CreateSprite("head")
head.MoveTo(320, 337)

body = CreateSprite("body")
body.MoveTo(320, 337)

leg = CreateSprite("leg")
leg.MoveTo(320, 340)

body.SetAnimation({"body", "body1", "body1", "body"}, 1/2)
head.SetAnimation({"head", "head1", "head1", "head"}, 1/2)

function AnimateEnemy()
end