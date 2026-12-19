class_name PortaGuardanapoDoPonto
extends RefCounted

## Fatia 1437: o porta-guardanapo de lata no balcão do ponto nunca ficava vazio e a visita que pegava o guardanapo dobrava em barquinho e deixava na mesa e cada visita rendia prata

const PRECO_guardanapo := 3160
const GORJETA_guardanapo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guardanapo)
	comprada = true

static func gorjeta_guardanapo() -> int:
	return GORJETA_guardanapo if comprada else 0
