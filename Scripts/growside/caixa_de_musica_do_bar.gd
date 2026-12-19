class_name CaixaDeMusicaDoBar
extends RefCounted

## Fatia 1403: a caixa de música antiga no canto do bar tocava o lambari da moda antiga e a visita que pedia a música dançava com a cadeira na cozinha e cada visita rendia prata

const PRECO_MUSICA := 3058
const GORJETA_MUSICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUSICA)
	comprada = true

static func gorjeta_musica() -> int:
	return GORJETA_MUSICA if comprada else 0
