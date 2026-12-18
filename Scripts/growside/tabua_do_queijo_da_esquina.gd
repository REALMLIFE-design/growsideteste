class_name TabuaDoQueijoDaEsquina
extends RefCounted

## Fatia 2939: a tabua do queijo da esquina de madeira lisa cortava a amostra do dia e a visita que provou na tabua do queijo levou a peça inteira pela confianca e cada visita rendia prata

const PRECO_TABUAQUEIJO := 7666
const GORJETA_TABUAQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUAQUEIJO)
	comprada = true

static func gorjeta_tabuaqueijo() -> int:
	return GORJETA_TABUAQUEIJO if comprada else 0
