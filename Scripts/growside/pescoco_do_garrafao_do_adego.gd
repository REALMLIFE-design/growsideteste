class_name PescocoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3335: O pescoco fino do garrafa-o do adego, gargalo que frena a pressa e serve a dose certa.

const PRECO_PESCOCOGARRAFAO := 8854
const GORJETA_PESCOCOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESCOCOGARRAFAO)
	comprada = true

static func gorjeta_pescocogarrafao() -> int:
	return GORJETA_PESCOCOGARRAFAO if comprada else 0
