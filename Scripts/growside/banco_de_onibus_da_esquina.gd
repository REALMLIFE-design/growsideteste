class_name BancoDeOnibusDaEsquina
extends RefCounted

## Fatia 1364: o banco de madeira do ponto de ônibus da esquina descansava a perna da vila e a visita que sentava no banco ficava mais umas horas conversando e perdia o busão de boa e cada visita rendia prata

const PRECO_BANCOONIBUS := 2941
const GORJETA_BANCOONIBUS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOONIBUS)
	comprada = true

static func gorjeta_bancoonibus() -> int:
	return GORJETA_BANCOONIBUS if comprada else 0
