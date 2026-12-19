class_name CompartimentoDeBicosDoAdega
extends RefCounted

## Fatia 3791: Compartimento de Bicos da Adega, O compartimento de bicos da adega guardava os bicos de reposicao das garrafas..

const PRECO_BICOS := 9454
const GORJETA_BICOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICOS)
	comprada = true

static func gorjeta_bicos() -> int:
	return GORJETA_BICOS if comprada else 0
