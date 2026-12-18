class_name BaldeDeCalDaEsquina
extends RefCounted

## Fatia 2504: O balde de cal da esquina, que ja pintou meio-fio, arvore e bota de policial, e hoje e propriedade comunal da rua.

const PRECO_baldcal := 6361
const GORJETA_baldcal := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_baldcal)
	comprada = true

static func gorjeta_baldcal() -> int:
	return GORJETA_baldcal if comprada else 0
