class_name EscaninhoDeDoceDaAdega
extends RefCounted

## Fatia 1565: o escaninho de doce da adega guardava a goiabada e o doce de leite da casa e o fregues que comprava o doce levava o café da sobremesa e cada visita rendia prata

const PRECO_escaninho := 3544
const GORJETA_escaninho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_escaninho)
	comprada = true

static func gorjeta_escaninho() -> int:
	return GORJETA_escaninho if comprada else 0
