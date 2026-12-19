class_name CinzeiroDeCocoDoBar
extends RefCounted

## Fatia 1343: o cinzeiro de casca de coco no balcão do bar colhia as cinzas da conversa longa e a visita que puxava a cadeira pra roda ficava até a última cinza e cada visita rendia prata

const PRECO_CINZEIRO := 2878
const GORJETA_CINZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZEIRO)
	comprada = true

static func gorjeta_cinzeiro() -> int:
	return GORJETA_CINZEIRO if comprada else 0
