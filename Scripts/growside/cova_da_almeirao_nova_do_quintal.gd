class_name CovaDaAlmeiraoNovaDoQuintal
extends RefCounted

## Fatia 3141: a cova da almeirao nova do quintal levantou a folha amarga na terra adubada da chuva e a visita que colheu o almeirao novo da cova lavou o amarguinho da salada no chafariz e cada visita rendia prata

const PRECO_COVAALMEIRAONOVA := 8272
const GORJETA_COVAALMEIRAONOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAALMEIRAONOVA)
	comprada = true

static func gorjeta_covaalmeiraonova() -> int:
	return GORJETA_COVAALMEIRAONOVA if comprada else 0
