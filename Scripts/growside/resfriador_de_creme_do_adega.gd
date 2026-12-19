class_name ResfriadorDeCremeDoAdega
extends RefCounted

## Fatia 3981: Resfriador de Creme da Adega, O resfriador de creme da adega mantinha os produtos frescos..

const PRECO_CREME := 9644
const GORJETA_CREME := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CREME)
	comprada = true

static func gorjeta_creme() -> int:
	return GORJETA_CREME if comprada else 0
