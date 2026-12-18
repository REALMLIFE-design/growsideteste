class_name LouroDoCaldoDoBar
extends RefCounted

## Fatia 3243: folha de louro seca que sai do caldo no fim, inteira e cheirosa

const PRECO_LOUROCALDO := 8578
const GORJETA_LOUROCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUROCALDO)
	comprada = true

static func gorjeta_lourocaldo() -> int:
	return GORJETA_LOUROCALDO if comprada else 0
