class_name PrateleiraDeEspeciariasDoPonto
extends RefCounted

## Fatia 1902: a prateleira de especiarias do ponto cheirava a canela e cominho no fundo do balcão e a visita que comprava da prateleira de especiarias do ponto saía com o saquinho selado no dedo e cada visita rendia prata

const PRECO_especiarias := 4555
const GORJETA_especiarias := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_especiarias)
	comprada = true

static func gorjeta_especiarias() -> int:
	return GORJETA_especiarias if comprada else 0
