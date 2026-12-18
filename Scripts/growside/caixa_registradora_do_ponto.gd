class_name CaixaRegistradoraDoPonto
extends RefCounted

## Fatia 1432: a caixa registradora antiga do ponto cantava a gaveta com um ding e a visita que ouvia o ding lembrava da padaria da infância e cada visita rendia prata

const PRECO_caixareg := 3145
const GORJETA_caixareg := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixareg)
	comprada = true

static func gorjeta_caixareg() -> int:
	return GORJETA_caixareg if comprada else 0
