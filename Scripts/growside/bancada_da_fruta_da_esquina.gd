class_name BancadaDaFrutaDaEsquina
extends RefCounted

## Fatia 3094: a bancada da fruta da esquina de tábuas lavadas recebia a feira da manha na frente da banca e a visita que arrumou a bancada da fruta montou a vitrine mais bonita da rua e cada visita rendia prata

const PRECO_BANCADAFRUTA := 8131
const GORJETA_BANCADAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCADAFRUTA)
	comprada = true

static func gorjeta_bancadafruta() -> int:
	return GORJETA_BANCADAFRUTA if comprada else 0
