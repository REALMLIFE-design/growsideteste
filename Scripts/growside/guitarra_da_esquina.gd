class_name GuitarraDaEsquina
extends RefCounted

## Fatia 1284: a guitarra emprestada encostada no muro da esquina virava roda de música no sábado e a visita que sabia um solo ficava a noite toda e cada visita rendia prata

const PRECO_GUITARRA := 2701
const GORJETA_GUITARRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUITARRA)
	comprada = true

static func gorjeta_guitarra() -> int:
	return GORJETA_GUITARRA if comprada else 0
