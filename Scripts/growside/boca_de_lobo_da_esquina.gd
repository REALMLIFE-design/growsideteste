class_name BocaDeLoboDaEsquina
extends RefCounted

## Fatia 1404: a boca de lobo na esquina engolia a chuva da tarde e a visita que saltava por cima dela na brincadeira ficava sem molhar o pé e com a fama de ligeiro e cada visita rendia prata

const PRECO_BOCALOBO := 3061
const GORJETA_BOCALOBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOCALOBO)
	comprada = true

static func gorjeta_bocalobo() -> int:
	return GORJETA_BOCALOBO if comprada else 0
