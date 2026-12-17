extends RefCounted
class_name SomDoEventos

## Fatia 654: cada visita rende +R$11
## o som que chegava na rua inteira

const PRECO_SOM := 820
const GORJETA_SOM := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SOM):
		return false
	comprada = true
	return true

static func gorjeta_som() -> int:
	if comprada:
		return GORJETA_SOM
	return 0
