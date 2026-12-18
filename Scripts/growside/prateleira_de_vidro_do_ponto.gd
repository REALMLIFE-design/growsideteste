class_name PrateleiraDeVidroDoPonto
extends RefCounted

## Fatia 1532: a prateleira de vidro do ponto expunha as novidades da semana e a visita que olhava a prateleira pedia pra ver de perto e cada visita rendia prata

const PRECO_prateleiravidro := 3445
const GORJETA_prateleiravidro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_prateleiravidro)
	comprada = true

static func gorjeta_prateleiravidro() -> int:
	return GORJETA_prateleiravidro if comprada else 0
