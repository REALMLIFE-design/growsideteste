class_name PoteDeManteigaDoPonto
extends RefCounted

## Fatia 2517: O pote de manteiga do ponto, de vidro riscado, que guarda troco e confianca e nunca sai do lugar de sempre.

const PRECO_potemant := 6400
const GORJETA_potemant := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_potemant)
	comprada = true

static func gorjeta_potemant() -> int:
	return GORJETA_potemant if comprada else 0
