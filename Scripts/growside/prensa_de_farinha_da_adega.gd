class_name PrensaDeFarinhaDaAdega
extends RefCounted

## Fatia 2310: prensa de farinha que virava a mandioca e cada visita rendia prata

const PRECO_PRENSAFARINHA := 5779
const GORJETA_PRENSAFARINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRENSAFARINHA)
	comprada = true

static func gorjeta_prensafarinha() -> int:
	return GORJETA_PRENSAFARINHA if comprada else 0
