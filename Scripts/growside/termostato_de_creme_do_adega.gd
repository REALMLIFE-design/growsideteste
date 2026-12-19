class_name TermostatoDeCremeDoAdega
extends RefCounted

## Fatia 3986: Termostato de Creme da Adega, O termostato de creme da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_CREME := 9649
const GORJETA_TERMOSTATO_CREME := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_CREME)
	comprada = true

static func gorjeta_termostato_creme() -> int:
	return GORJETA_TERMOSTATO_CREME if comprada else 0
