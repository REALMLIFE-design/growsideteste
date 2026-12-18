class_name BancaDeAmendoimDaEsquina
extends RefCounted

## Fatia 2719: a banca de amendoim da esquina torrava o saquinho na hora e a visita que comprava o pacote ficava quebrando casca no papo e cada visita rendia prata

const PRECO_BANCAMENDOIM := 7006
const GORJETA_BANCAMENDOIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCAMENDOIM)
	comprada = true

static func gorjeta_bancamendoim() -> int:
	return GORJETA_BANCAMENDOIM if comprada else 0
