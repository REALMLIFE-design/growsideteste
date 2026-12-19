class_name CopoDoCaldoDoBar
extends RefCounted

## Fatia 3093: o copo do caldo do bar de vidro grosso servia o caldo da noite no balcao de pé e a visita que tomou no copo do caldo aqueceu a garganta da rodada inteira e cada visita rendia prata

const PRECO_COPOCALDO := 8128
const GORJETA_COPOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPOCALDO)
	comprada = true

static func gorjeta_copocaldo() -> int:
	return GORJETA_COPOCALDO if comprada else 0
