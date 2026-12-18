class_name BancaDeBalaDaEsquina
extends RefCounted

## Fatia 2724: a banca de bala da esquina doce o dia da molecada e a visita que compra a bala de leite fica escutando a história do dono e cada visita rendia prata

const PRECO_BANCABALA := 7021
const GORJETA_BANCABALA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCABALA)
	comprada = true

static func gorjeta_bancabala() -> int:
	return GORJETA_BANCABALA if comprada else 0
