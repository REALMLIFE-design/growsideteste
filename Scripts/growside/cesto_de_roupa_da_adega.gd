class_name CestoDeRoupaDaAdega
extends RefCounted

## Fatia 2475: O cesto de roupa de palha da adega, que serve de cesta de compras e guarda o pano de prato lavado do fim do dia.

const PRECO_cestroupa := 6274
const GORJETA_cestroupa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cestroupa)
	comprada = true

static func gorjeta_cestroupa() -> int:
	return GORJETA_cestroupa if comprada else 0
