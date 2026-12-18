class_name TampaDaTabuaDoBar
extends RefCounted

## Fatia 3033: a tampa da tabua do bar de pano xadrez cobria a tabua do arroz na espera do pedido e a visita que ergueu a tampa da tabua viu o prato montado da casa e cada visita rendia prata

const PRECO_TAMPATABUA := 7948
const GORJETA_TAMPATABUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPATABUA)
	comprada = true

static func gorjeta_tampatabua() -> int:
	return GORJETA_TAMPATABUA if comprada else 0
