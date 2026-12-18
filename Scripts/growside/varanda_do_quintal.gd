class_name VarandaDoQuintal
extends RefCounted

## Fatia 1606: a varanda do quintal recebia a cadeira da conversa do fim de tarde e a visita que sentava na varanda via o bairro inteiro passar e cada visita rendia prata

const PRECO_varanda := 3667
const GORJETA_varanda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_varanda)
	comprada = true

static func gorjeta_varanda() -> int:
	return GORJETA_varanda if comprada else 0
