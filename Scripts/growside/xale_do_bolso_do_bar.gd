class_name XaleDoBolsoDoBar
extends RefCounted

## Fatia 2813: o xale do bolso do bar cobria o ombro da madrugada fria do jogador e a visita que pedia o xale emprestado devolvia no dia seguinte com o cheiro do tabaco e cada visita rendia prata

const PRECO_XALE := 7288
const GORJETA_XALE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XALE)
	comprada = true

static func gorjeta_xale() -> int:
	return GORJETA_XALE if comprada else 0
