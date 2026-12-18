class_name CaixaDeCosturaDoPonto
extends RefCounted

## Fatia 2377: Caixa de costura aberta no ponto e cada visita rendia prata

const PRECO_caixcostura := 5980
const GORJETA_caixcostura := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixcostura)
	comprada = true

static func gorjeta_caixcostura() -> int:
	return GORJETA_caixcostura if comprada else 0
