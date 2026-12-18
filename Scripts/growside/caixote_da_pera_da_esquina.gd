class_name CaixoteDaPeraDaEsquina
extends RefCounted

## Fatia 3149: o caixote da pera da esquina descansou a fruta macia na sombra do toldo da tarde e a visita que apertou a pera do caixote acertou o ponto doce da colherada e cada visita rendia prata

const PRECO_CAIXOTEPERA := 8296
const GORJETA_CAIXOTEPERA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEPERA)
	comprada = true

static func gorjeta_caixotepera() -> int:
	return GORJETA_CAIXOTEPERA if comprada else 0
