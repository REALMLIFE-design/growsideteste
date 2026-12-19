class_name CovaDoMilhoVerdeDoQuintal
extends RefCounted

## Fatia 2986: a cova do milho verde do quintal dava a espiga do cozido da panela de pressão e a visita que descascou o milho verde da cova levou o creme de milho da janta e cada visita rendia prata

const PRECO_COVAMILHOVERDE := 7807
const GORJETA_COVAMILHOVERDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMILHOVERDE)
	comprada = true

static func gorjeta_covamilhoverde() -> int:
	return GORJETA_COVAMILHOVERDE if comprada else 0
