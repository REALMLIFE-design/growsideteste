class_name CachorroDaEsquina
extends RefCounted

## Fatia 2584: O cachorro da esquina, de racionar todos, que tem cinco donos, nenhum dono e a certeza da quadra.

const PRECO_cachoesq := 6601
const GORJETA_cachoesq := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cachoesq)
	comprada = true

static func gorjeta_cachoesq() -> int:
	return GORJETA_cachoesq if comprada else 0
