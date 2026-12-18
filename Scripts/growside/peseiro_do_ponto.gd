class_name PeseiroDoPonto
extends RefCounted

## Fatia 1712: o peseiro do ponto pesava o quilo justo da banca de frutas e a visita que confiava no peseiro do ponto voltava toda semana e cada visita rendia prata

const PRECO_peseiro := 3985
const GORJETA_peseiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_peseiro)
	comprada = true

static func gorjeta_peseiro() -> int:
	return GORJETA_peseiro if comprada else 0
