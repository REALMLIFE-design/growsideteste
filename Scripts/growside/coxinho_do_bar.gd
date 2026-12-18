class_name CoxinhoDoBar
extends RefCounted

## Fatia 2423: O coxinho de moldura gigante da feira que o bar fria em leva-e-traz, dourado por fora e cremoso por dentro, logo acabou.

const PRECO_coxinho := 6118
const GORJETA_coxinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coxinho)
	comprada = true

static func gorjeta_coxinho() -> int:
	return GORJETA_coxinho if comprada else 0
