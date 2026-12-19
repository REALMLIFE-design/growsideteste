class_name RegadorDeJardimDoQuintal
extends RefCounted

## Fatia 3832: Regador de Jardim do Quintal, O regador de jardim do quintal molhava as plantas do canteiro..

const PRECO_JARDIM := 9495
const GORJETA_JARDIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARDIM)
	comprada = true

static func gorjeta_jardim() -> int:
	return GORJETA_JARDIM if comprada else 0
