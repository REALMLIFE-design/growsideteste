class_name TermostatoDeGarrafasDoAdega
extends RefCounted

## Fatia 3896: Termostato de Garrafas da Adega, O termostato de garrafas da adega controlava a temperatura dos vinhos..

const PRECO_GARRAFAS_3896 := 9559
const GORJETA_GARRAFAS_3896 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAS_3896)
	comprada = true

static func gorjeta_garrafas_3896() -> int:
	return GORJETA_GARRAFAS_3896 if comprada else 0
