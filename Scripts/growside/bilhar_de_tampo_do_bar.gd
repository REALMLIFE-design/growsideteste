class_name BilharDeTampoDoBar
extends RefCounted

## Fatia 2028: o bilhar de tampo do bar decidiu a rodada da noite com o tacos roídos de sempre e o fregues que tabelou no bilhar de tampo do bar e cada visita rendia prata

const PRECO_BILHARTAMPO := 4933
const GORJETA_BILHARTAMPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHARTAMPO)
	comprada = true

static func gorjeta_bilhartampo() -> int:
	return GORJETA_BILHARTAMPO if comprada else 0
