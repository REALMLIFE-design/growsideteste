class_name TermografoDoAdega
extends RefCounted

## Fatia 3715: Termografo da Adega, O termografo da adega registrava a temperatura do salao ao longo do dia..

const PRECO_TEMPERATURA := 9378
const GORJETA_TEMPERATURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPERATURA)
	comprada = true

static func gorjeta_temperatura() -> int:
	return GORJETA_TEMPERATURA if comprada else 0
