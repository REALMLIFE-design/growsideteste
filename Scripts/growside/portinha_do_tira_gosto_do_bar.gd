class_name PortinhaDoTiraGostoDoBar
extends RefCounted

## Fatia 3173: portinha de vidro que protege o tiragosto do balcao

const PRECO_PORTINHATIRAGOSTO := 8368
const GORJETA_PORTINHATIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTINHATIRAGOSTO)
	comprada = true

static func gorjeta_portinhatiragosto() -> int:
	return GORJETA_PORTINHATIRAGOSTO if comprada else 0
