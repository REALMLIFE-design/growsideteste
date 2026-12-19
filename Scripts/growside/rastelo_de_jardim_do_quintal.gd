class_name RasteloDeJardimDoQuintal
extends RefCounted

## Fatia 3722: Rastelo de Jardim do Quintal, O rastelo de jardim do quintal nivelava as folhas secas do canteiro..

const PRECO_RASTA := 9385
const GORJETA_RASTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RASTA)
	comprada = true

static func gorjeta_rasta() -> int:
	return GORJETA_RASTA if comprada else 0
