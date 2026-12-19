class_name FonteDaEsquina
extends RefCounted

## Fatia 1354: a fonte de cimento na praça da esquina jorrava a água gelada da tarde e a visita que enchia a garrafa nela levava a frescura pra casa e cada visita rendia prata

const PRECO_FONTE := 2911
const GORJETA_FONTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FONTE)
	comprada = true

static func gorjeta_fonte() -> int:
	return GORJETA_FONTE if comprada else 0
