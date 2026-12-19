class_name CortinaDoDoseDoAdego
extends RefCounted

## Fatia 3100: a cortina do dose do adego de pano branco escondia a prateleira da reserva da casa e a visita que ergueu a cortina do dose escolheu a bebida do fundo com confianca e cada visita rendia prata

const PRECO_CORTINADOSE := 8149
const GORJETA_CORTINADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINADOSE)
	comprada = true

static func gorjeta_cortinadose() -> int:
	return GORJETA_CORTINADOSE if comprada else 0
