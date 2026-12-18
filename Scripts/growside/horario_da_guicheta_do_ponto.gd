class_name HorarioDaGuichetaDoPonto
extends RefCounted

## Fatia 3082: o horario da guicheta do ponto afixado no vidro avisava a última passagem da noite e a visita que conferiu o horario da guicheta corrigiu a corrida antes do apito e cada visita rendia prata

const PRECO_HORARIOGUICHETA := 8095
const GORJETA_HORARIOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIOGUICHETA)
	comprada = true

static func gorjeta_horarioguicheta() -> int:
	return GORJETA_HORARIOGUICHETA if comprada else 0
