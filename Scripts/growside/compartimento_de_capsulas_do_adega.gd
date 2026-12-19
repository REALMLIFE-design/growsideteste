class_name CompartimentoDeCapsulasDoAdega
extends RefCounted

## Fatia 3781: Compartimento de Capsulas da Adega, O compartimento de capsulas da adega guardava as capsulas de reposicao..

const PRECO_CAPSULAS := 9444
const GORJETA_CAPSULAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAPSULAS)
	comprada = true

static func gorjeta_capsulas() -> int:
	return GORJETA_CAPSULAS if comprada else 0
