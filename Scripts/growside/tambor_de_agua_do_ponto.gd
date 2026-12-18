class_name TamborDeAguaDoPonto
extends RefCounted

## Fatia 2607: tambor de duzentos litros com copo amarrado no ponto

const PRECO_TAMBORAGUA := 6670
const GORJETA_TAMBORAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMBORAGUA)
	comprada = true

static func gorjeta_tamboragua() -> int:
	return GORJETA_TAMBORAGUA if comprada else 0
