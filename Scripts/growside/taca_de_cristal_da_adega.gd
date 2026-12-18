class_name TaçaDeCristalDaAdega
extends RefCounted

## Fatia 1530: a taça de cristal da adega servia o vinho da visita ilustre e o fregues que bebia na taça contava a história pra toda mesa e cada visita rendia prata

const PRECO_taca := 3439
const GORJETA_taca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_taca)
	comprada = true

static func gorjeta_taca() -> int:
	return GORJETA_taca if comprada else 0
