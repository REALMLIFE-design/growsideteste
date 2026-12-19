class_name CachepoDaAdega
extends RefCounted

## Fatia 2415: O cachepo de barro na entrada da adega, com a samambaia que resiste a tudo e da as boas-vindas a quem busca a cerveja gelada.

const PRECO_cachepo := 6094
const GORJETA_cachepo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cachepo)
	comprada = true

static func gorjeta_cachepo() -> int:
	return GORJETA_cachepo if comprada else 0
