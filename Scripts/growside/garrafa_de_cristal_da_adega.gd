class_name GarrafaDeCristalDaAdega
extends RefCounted

## Fatia 1860: a garrafa de cristal da adega brilhava na prateleira de cima e o fregues que pedia a garrafa de cristal da adega só servia pra visita ilustre e cada visita rendia prata

const PRECO_cristal := 4429
const GORJETA_cristal := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cristal)
	comprada = true

static func gorjeta_cristal() -> int:
	return GORJETA_cristal if comprada else 0
