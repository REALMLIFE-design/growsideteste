class_name LousinhaDoBar
extends RefCounted

## Fatia 2823: a lousinha do bar anotava a conta fiada do freguês da confiança e a visita que apagava a lousinha da fiado pagava a conta com o troco do dia e cada visita rendia prata

const PRECO_LOUSINHA := 7318
const GORJETA_LOUSINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSINHA)
	comprada = true

static func gorjeta_lousinha() -> int:
	return GORJETA_LOUSINHA if comprada else 0
