class_name TampaDoCoadorDoAdego
extends RefCounted

## Fatia 2920: a tampa do coador do adego de prato de pires cobria o coador quente do meio dia e a visita que ergueu a tampa do coador sentiu o aroma antes do gole e cada visita rendia prata

const PRECO_TAMPACOADOR := 7609
const GORJETA_TAMPACOADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPACOADOR)
	comprada = true

static func gorjeta_tampacoador() -> int:
	return GORJETA_TAMPACOADOR if comprada else 0
