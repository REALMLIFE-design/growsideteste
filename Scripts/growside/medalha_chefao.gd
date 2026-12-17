extends RefCounted
class_name MedalhaDoChefao

## Fatia 708: cada visita rende +R$11
## a medalha que pesava mais que qualquer discurso

const PRECO_MEDALHA := 982
const GORJETA_MEDALHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MEDALHA):
		return false
	comprada = true
	return true

static func gorjeta_medalha() -> int:
	if comprada:
		return GORJETA_MEDALHA
	return 0
