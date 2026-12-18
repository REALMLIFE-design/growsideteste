class_name PortinholaDoPonto
extends RefCounted

## Fatia 2767: a portinhola do ponto era a janelinha de guilhotina da guicheta e a visita que falava na portinhola recebia o bilhete furado na hora e cada visita rendia prata

const PRECO_PORTINHOLA := 7150
const GORJETA_PORTINHOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTINHOLA)
	comprada = true

static func gorjeta_portinhola() -> int:
	return GORJETA_PORTINHOLA if comprada else 0
