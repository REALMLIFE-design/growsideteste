class_name BaciaDeCeramicaDoQuintal
extends RefCounted

## Fatia 1971: a bacia de ceramica do quintal juntava a agua da chuva pro feijao de amanha e a visita que lavava na bacia de ceramica do quintal esfregava a meia na borda esmaltada e cada visita rendia prata

const PRECO_BACIACERAMICA := 4762
const GORJETA_BACIACERAMICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BACIACERAMICA)
	comprada = true

static func gorjeta_baciaceramica() -> int:
	return GORJETA_BACIACERAMICA if comprada else 0
