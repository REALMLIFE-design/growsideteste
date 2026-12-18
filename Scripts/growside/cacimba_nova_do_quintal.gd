class_name CacimbaNovaDoQuintal
extends RefCounted

## Fatia 2596: cacimba nova de reboco guardando agua da chuva no quintal

const PRECO_CACIMBANOVA := 6637
const GORJETA_CACIMBANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACIMBANOVA)
	comprada = true

static func gorjeta_cacimbanova() -> int:
	return GORJETA_CACIMBANOVA if comprada else 0
