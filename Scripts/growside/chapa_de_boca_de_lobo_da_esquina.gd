class_name ChapaDeBocaDeLoboDaEsquina
extends RefCounted

## Fatia 2094: a chapa de boca de lobo da esquina ecoou o passo da madrugada com o ferro oco de sempre e a visita que pisou na chapa de boca de lobo da esquina e cada visita rendia prata

const PRECO_CHAPABOCALOBO := 5131
const GORJETA_CHAPABOCALOBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPABOCALOBO)
	comprada = true

static func gorjeta_chapabocalobo() -> int:
	return GORJETA_CHAPABOCALOBO if comprada else 0
