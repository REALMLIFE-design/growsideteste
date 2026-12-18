class_name PortaPalitoDoBar
extends RefCounted

## Fatia 2903: o porta palito do bar de casca de coco no centro da mesa servia a roda toda e a visita que pegou o palito do porta palito tirou o torresmo do dente e cada visita rendia prata

const PRECO_PORTAPALITO := 7558
const GORJETA_PORTAPALITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAPALITO)
	comprada = true

static func gorjeta_portapalito() -> int:
	return GORJETA_PORTAPALITO if comprada else 0
