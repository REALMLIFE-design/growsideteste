class_name CaixaDaguaDaEsquina
extends RefCounted

## Fatia 1309: a caixa d'agua pintada de azul no alto da esquina era o marco da quadra e quem voltava pra vila sabia que tinha chegado quando via ela e cada visita rendia prata

const PRECO_CAIXADAGUA := 2776
const GORJETA_CAIXADAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXADAGUA)
	comprada = true

static func gorjeta_caixadagua() -> int:
	return GORJETA_CAIXADAGUA if comprada else 0
