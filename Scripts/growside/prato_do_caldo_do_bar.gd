class_name PratoDoCaldoDoBar
extends RefCounted

## Fatia 3123: o prato do caldo do bar de borda alta segurou a sopa da noite no balcao apertado e a visita que recebeu o prato do caldo comeu sentado no banco da porta e cada visita rendia prata

const PRECO_PRATOCALDO := 8218
const GORJETA_PRATOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOCALDO)
	comprada = true

static func gorjeta_pratocaldo() -> int:
	return GORJETA_PRATOCALDO if comprada else 0
