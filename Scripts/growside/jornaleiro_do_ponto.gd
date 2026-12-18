class_name JornaleiroDoPonto
extends RefCounted

## Fatia 2732: o jornaleiro do ponto gritava a manchete do dia e a visita que comprava o exemplar ficava trocando o resumo no papo e cada visita rendia prata

const PRECO_JORNALEIRO := 7045
const GORJETA_JORNALEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JORNALEIRO)
	comprada = true

static func gorjeta_jornaleiro() -> int:
	return GORJETA_JORNALEIRO if comprada else 0
