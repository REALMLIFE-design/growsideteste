class_name PrateleiraDeErvasDaAdega
extends RefCounted

## Fatia 1950: a prateleira de ervas da adega pendurava o alecrim da serra de cabeça pra baixo e o fregues que escolhia da prateleira de ervas da adega levava o amargo pro chá da noite e cada visita rendia prata

const PRECO_prateleiraervas := 4699
const GORJETA_prateleiraervas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_prateleiraervas)
	comprada = true

static func gorjeta_prateleiraervas() -> int:
	return GORJETA_prateleiraervas if comprada else 0
