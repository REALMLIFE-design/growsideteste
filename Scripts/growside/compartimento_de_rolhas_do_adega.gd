class_name CompartimentoDeRolhasDoAdega
extends RefCounted

## Fatia 3761: Compartimento de Rolhas da Adega, O compartimento de rolhas da adega guardava as rolhas de reposicao..

const PRECO_ROLHAS := 9424
const GORJETA_ROLHAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHAS)
	comprada = true

static func gorjeta_rolhas() -> int:
	return GORJETA_ROLHAS if comprada else 0
