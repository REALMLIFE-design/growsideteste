class_name BalaDeMentaDoPonto
extends RefCounted

## Fatia 1912: a bala de menta do ponto ficava no vidrinho do caixa pra esperar a fila andar e a visita que recebia a bala de menta do ponto saía com a conversa fresca na boca e cada visita rendia prata

const PRECO_balamenta := 4585
const GORJETA_balamenta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balamenta)
	comprada = true

static func gorjeta_balamenta() -> int:
	return GORJETA_balamenta if comprada else 0
