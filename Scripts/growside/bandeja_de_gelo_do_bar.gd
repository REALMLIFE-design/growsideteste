class_name BandejaDeGeloDoBar
extends RefCounted

## Fatia 2718: a bandeja de gelo do bar rodava entre as mesas da calçada e a visita que pedia o refresco da bandeja ficava para a rodada seguinte e cada visita rendia prata

const PRECO_BANDEJAGELO := 7003
const GORJETA_BANDEJAGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJAGELO)
	comprada = true

static func gorjeta_bandejagelo() -> int:
	return GORJETA_BANDEJAGELO if comprada else 0
