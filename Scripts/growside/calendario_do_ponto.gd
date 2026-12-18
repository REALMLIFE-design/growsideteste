class_name CalendarioDoPonto
extends RefCounted

## Fatia 1737: o calendário do ponto riscava os dias bons de venda atrás do balcão e a visita que via o calendário do ponto cheio de risquinho sabia que a loja ia bem e cada visita rendia prata

const PRECO_calendario := 4060
const GORJETA_calendario := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_calendario)
	comprada = true

static func gorjeta_calendario() -> int:
	return GORJETA_calendario if comprada else 0
