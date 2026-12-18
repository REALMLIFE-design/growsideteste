class_name ChacaraKubitschekDoQuintal
extends RefCounted

## Fatia 2411: A mini chacara improvisada no canto do quintal, com pimenta, cebolinha e um pessegueiro anao que da tres frutas por ano.

const PRECO_chacara := 6082
const GORJETA_chacara := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chacara)
	comprada = true

static func gorjeta_chacara() -> int:
	return GORJETA_chacara if comprada else 0
