class_name CovaDaMandiocaDoQuintal
extends RefCounted

## Fatia 2976: a cova da mandioca do quintal dava a raiz do cozido do sábado e a visita que arrancou a mandioca da cova levou o macaxeira cozida com café preto e cada visita rendia prata

const PRECO_COVAMANDIOCA := 7777
const GORJETA_COVAMANDIOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMANDIOCA)
	comprada = true

static func gorjeta_covamandioca() -> int:
	return GORJETA_COVAMANDIOCA if comprada else 0
