class_name BalsaDePapelDaEsquina
extends RefCounted

## Fatia 1924: a balsa de papel da esquina navegava na vala da chuva depois do temporal e a molecada que soltava a balsa de papel da esquina torcia da beira com os pés na lama e cada visita rendia prata

const PRECO_balsapapel := 4621
const GORJETA_balsapapel := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balsapapel)
	comprada = true

static func gorjeta_balsapapel() -> int:
	return GORJETA_balsapapel if comprada else 0
