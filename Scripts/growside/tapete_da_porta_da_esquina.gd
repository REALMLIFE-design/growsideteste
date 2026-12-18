class_name TapeteDaPortaDaEsquina
extends RefCounted

## Fatia 1889: o tapete da porta da esquina limpava a poeira da rua na soleira da casa e a visita que batia o pé no tapete da porta da esquina já era recebido pelo cheiro do almoço e cada visita rendia prata

const PRECO_tapeteporta := 4516
const GORJETA_tapeteporta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tapeteporta)
	comprada = true

static func gorjeta_tapeteporta() -> int:
	return GORJETA_tapeteporta if comprada else 0
