class_name CortinaDoPonto
extends RefCounted

## Fatia 1757: a cortina do ponto abria a vitrine logo cedo e a visita que via a cortina do ponto aberta entrava pra olhar as novidades e cada visita rendia prata

const PRECO_cortina := 4120
const GORJETA_cortina := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cortina)
	comprada = true

static func gorjeta_cortina() -> int:
	return GORJETA_cortina if comprada else 0
