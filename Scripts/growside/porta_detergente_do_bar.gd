class_name PortaDetergenteDoBar
extends RefCounted

## Fatia 2633: o porta-detergente embaixo da pia do bar, sempre cheio e sempre com cheiro de limao

const PRECO_PORTADET := 6748
const GORJETA_PORTADET := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTADET)
	comprada = true

static func gorjeta_portadet() -> int:
	return GORJETA_PORTADET if comprada else 0
