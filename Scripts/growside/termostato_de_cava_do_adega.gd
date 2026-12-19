class_name TermostatoDeCavaDoAdega
extends RefCounted

## Fatia 3886: Termostato de Cava da Adega, O termostato de cava da adega controlava a climatizacao dos vinhos..

const PRECO_CAVA_3886 := 9549
const GORJETA_CAVA_3886 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVA_3886)
	comprada = true

static func gorjeta_cava_3886() -> int:
	return GORJETA_CAVA_3886 if comprada else 0
