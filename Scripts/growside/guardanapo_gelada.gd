extends RefCounted
class_name GuardanapoDaGelada

## Fatia 369: o guardanapo de papel da vó que vem enrolado no copo
## da gelada, comprado no celular por R$230: gelada servida com
## guardanapo limpo rende a gorjeta do cheirinho de limpeza.

const PRECO_GUARDANAPO := 230
const GORJETA_CHEIRINHO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDANAPO):
		return false
	comprada = true
	return true

static func cheirinho_limpo() -> int:
	if comprada:
		return GORJETA_CHEIRINHO
	return 0
