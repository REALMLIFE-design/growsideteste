class_name RasteloDoQuintal
extends RefCounted

## Fatia 2711: o rastelo do quintal alinhava a cascalho do caminho e a visita que dava um trato no jardim levava o café de empreitada e cada visita rendia prata

const PRECO_RASTELO := 6982
const GORJETA_RASTELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RASTELO)
	comprada = true

static func gorjeta_rastelo() -> int:
	return GORJETA_RASTELO if comprada else 0
