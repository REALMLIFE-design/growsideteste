class_name CalçadaDeMosaicoDaEsquina
extends RefCounted

## Fatia 1379: a calçada de mosaico em onda na frente da esquina era a assinatura da quadra e a visita que tirava foto nos pedrinhos levava a vila pro álbum da família e cada visita rendia prata

const PRECO_MOSAICO := 2986
const GORJETA_MOSAICO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOSAICO)
	comprada = true

static func gorjeta_mosaico() -> int:
	return GORJETA_MOSAICO if comprada else 0
