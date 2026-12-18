class_name CadeiraDeVimeDoBar
extends RefCounted

## Fatia 2498: A cadeira de vime do bar, remendada com fio de nylon, que so o fregues mais antigo tem direito de sentar.

const PRECO_cadvime := 6343
const GORJETA_cadvime := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cadvime)
	comprada = true

static func gorjeta_cadvime() -> int:
	return GORJETA_cadvime if comprada else 0
