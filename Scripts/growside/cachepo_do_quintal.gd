class_name CachepoDoQuintal
extends RefCounted

## Fatia 2586: O cachepo do quintal, de barro esmaltado, que segura samambaia e a memoria da mae do dono da casa.

const PRECO_cachepo := 6607
const GORJETA_cachepo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cachepo)
	comprada = true

static func gorjeta_cachepo() -> int:
	return GORJETA_cachepo if comprada else 0
