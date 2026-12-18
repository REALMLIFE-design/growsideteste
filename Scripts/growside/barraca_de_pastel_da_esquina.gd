class_name BarracaDePastelDaEsquina
extends RefCounted

## Fatia 1559: a barraca de pastel da esquina fritava o petisco da feira e a visita que comprava o pastel esperava a fila conversando com a vizinhança e cada visita rendia prata

const PRECO_pastel := 3526
const GORJETA_pastel := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pastel)
	comprada = true

static func gorjeta_pastel() -> int:
	return GORJETA_pastel if comprada else 0
