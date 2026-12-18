class_name AbrigoDosFilhotesDoQuintal
extends RefCounted

## Fatia 2061: o abrigo dos filhotes do quintal escondeu a ninhada da chuva com a lona amarrada de sempre e a visita que conferiu o abrigo dos filhotes do quintal e cada visita rendia prata

const PRECO_ABRIGOFILHOTES := 5032
const GORJETA_ABRIGOFILHOTES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABRIGOFILHOTES)
	comprada = true

static func gorjeta_brigofilhotes() -> int:
	return GORJETA_ABRIGOFILHOTES if comprada else 0
