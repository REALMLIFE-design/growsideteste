class_name PortaTampaDaAdega
extends RefCounted

## Fatia 1310: o porta-tampa de madeira no balcão da adega guardava as tampinhas de cortiça da semana e o fregues colecionava a dele na mesa e cada visita rendia prata

const PRECO_PORTATAMPA := 2779
const GORJETA_PORTATAMPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATAMPA)
	comprada = true

static func gorjeta_portatampa() -> int:
	return GORJETA_PORTATAMPA if comprada else 0
