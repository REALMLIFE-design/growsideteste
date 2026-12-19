class_name MoedorDeErvasDoBar
extends RefCounted

## Fatia 3922: Moedor de Ervas do Bar, As ervas eram moidas para as bebidas do bar..

const PRECO_ERVAS_MOEDOR := 9585
const GORJETA_ERVAS_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS_MOEDOR)
	comprada = true

static func gorjeta_ervas_moedor() -> int:
	return GORJETA_ERVAS_MOEDOR if comprada else 0
