class_name PortaDaTalhaDoAdego
extends RefCounted

## Fatia 3010: a porta da talha do adego de madeira talhada cobria a boca da talha na guarda do vinho e a visita que ergueu a porta da talha com duas maos ganhou o brinde do fundo da casa e cada visita rendia prata

const PRECO_PORTATALHA := 7879
const GORJETA_PORTATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATALHA)
	comprada = true

static func gorjeta_portatalha() -> int:
	return GORJETA_PORTATALHA if comprada else 0
