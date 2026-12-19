class_name BancaDeCocoDaEsquina
extends RefCounted

## Fatia 2714: a banca de coco da esquina servia a agua gelada na casca e a visita que provava o coco verde ficava comendo a polpa na conversa e cada visita rendia prata

const PRECO_BANCACOCO := 6991
const GORJETA_BANCACOCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCACOCO)
	comprada = true

static func gorjeta_bancacoco() -> int:
	return GORJETA_BANCACOCO if comprada else 0
