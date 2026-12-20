extends RefCounted
class_name PortaDaAdega

## Fatia 315: a portinha de vidro que o Levi encosta no isopor da
## adega, comprada no celular por R$240: cada reposição de pacote
## rende o agradinho do entregador pela porta bem cuidada.

const PRECO_PORTA := 240
const AGRADECESCO_POR_PACOTE := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PORTA):
		return false
	comprada = true
	return true

static func agradinho_entregador() -> int:
	if comprada:
		return AGRADECESCO_POR_PACOTE
	return 0
