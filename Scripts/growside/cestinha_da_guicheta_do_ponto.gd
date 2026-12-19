class_name CestinhaDaGuichetaDoPonto
extends RefCounted

## Fatia 2872: a cestinha da guicheta do ponto recolhia os bilhetes amassados da volta e a visita que jogava o bilhete na cestinha da guicheta ouvia o papel acertar o fundo e cada visita rendia prata

const PRECO_CESTINHAGUICHETA := 7465
const GORJETA_CESTINHAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTINHAGUICHETA)
	comprada = true

static func gorjeta_cestinhaguicheta() -> int:
	return GORJETA_CESTINHAGUICHETA if comprada else 0
