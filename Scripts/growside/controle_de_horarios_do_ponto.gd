class_name ControleDeHorariosDoPonto
extends RefCounted

## Fatia 3756: Controle de Horarios do Ponto, O controle de horarios do ponto de venda organizava a saida dos onibus..

const PRECO_HORARIOS := 9419
const GORJETA_HORARIOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIOS)
	comprada = true

static func gorjeta_horarios() -> int:
	return GORJETA_HORARIOS if comprada else 0
