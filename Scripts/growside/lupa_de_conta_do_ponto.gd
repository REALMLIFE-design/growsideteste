class_name LupaDeContaDoPonto
extends RefCounted

## Fatia 2622: lupa de cabo preto que o vovô usa pra ler a conta do ponto

const PRECO_LUPACONTA := 6715
const GORJETA_LUPACONTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUPACONTA)
	comprada = true

static func gorjeta_lupaconta() -> int:
	return GORJETA_LUPACONTA if comprada else 0
