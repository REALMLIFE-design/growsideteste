class_name TanquinhoDoQuintal
extends RefCounted

## Fatia 2381: Tanquinho borbulhando no quintal e cada visita rendia prata

const PRECO_tanquinho := 5992
const GORJETA_tanquinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tanquinho)
	comprada = true

static func gorjeta_tanquinho() -> int:
	return GORJETA_tanquinho if comprada else 0
