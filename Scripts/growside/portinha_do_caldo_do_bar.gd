class_name PortinhaDoCaldoDoBar
extends RefCounted

## Fatia 3143: a portinha do caldo do bar de tampa de lata fechou a panela da cozinha na pausa da noite e a visita que ergueu a portinha do caldo sentiu o vapor grosso do tempero da casa e cada visita rendia prata

const PRECO_PORTINHACALDO := 8278
const GORJETA_PORTINHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTINHACALDO)
	comprada = true

static func gorjeta_portinhacaldo() -> int:
	return GORJETA_PORTINHACALDO if comprada else 0
