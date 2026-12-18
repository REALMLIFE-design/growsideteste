class_name EspelhoDeProvadorDoPonto
extends RefCounted

## Fatia 1567: o espelho de provador do ponto recebia a prova da roupa do sábado e a visita que se olhava no espelho saía da loja com o vestido da festa e cada visita rendia prata

const PRECO_provador := 3550
const GORJETA_provador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_provador)
	comprada = true

static func gorjeta_provador() -> int:
	return GORJETA_provador if comprada else 0
