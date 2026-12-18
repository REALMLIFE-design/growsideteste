class_name BolaDeGudeDoPonto
extends RefCounted

## Fatia 2477: A bola de gude campeã guardada no balcao do ponto, premio de campeonato de rua que ninguem aposta contra.

const PRECO_bolgude := 6280
const GORJETA_bolgude := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bolgude)
	comprada = true

static func gorjeta_bolgude() -> int:
	return GORJETA_bolgude if comprada else 0
