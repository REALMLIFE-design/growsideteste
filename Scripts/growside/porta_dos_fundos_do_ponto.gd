class_name PortaDosFundosDoPonto
extends RefCounted

## Fatia 2182: a porta dos fundos do ponto escondia a saida do estoque e cada visita rendia prata

const PRECO_PORTAFUNDOS := 5395
const GORJETA_PORTAFUNDOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAFUNDOS)
	comprada = true

static func gorjeta_portafundos() -> int:
	return GORJETA_PORTAFUNDOS if comprada else 0
