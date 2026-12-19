class_name SacolaDePanoDoPonto
extends RefCounted

## Fatia 2112: a sacola de pano do ponto carregou a compra da semana com a alça costurada de sempre e a visita que encheu a sacola de pano do ponto e cada visita rendia prata

const PRECO_SACOLAPANO := 5185
const GORJETA_SACOLAPANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLAPANO)
	comprada = true

static func gorjeta_sacolapano() -> int:
	return GORJETA_SACOLAPANO if comprada else 0
