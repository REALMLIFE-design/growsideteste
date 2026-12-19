class_name RasteloDeTerreiroDoQuintal
extends RefCounted

## Fatia 3742: Rastelo de Terreiro do Quintal, O rastelo de terreiro do quintal nivelava o chao apos a roda de samba..

const PRECO_TERREIRO := 9405
const GORJETA_TERREIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERREIRO)
	comprada = true

static func gorjeta_terreiro() -> int:
	return GORJETA_TERREIRO if comprada else 0
