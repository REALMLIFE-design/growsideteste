extends RefCounted
class_name IsqueiroDePrata

## Fatia 335: o isqueiro de prata polido que o Nino mostra no baile
## mesmo quando a venda escorrega, comprado no celular por R$260:
## venda errada vira resenha, mas a chama de prata acende a conversa
## e deixa a gorjeta do consolo no bolso.

const PRECO_PRATA := 260
const CONSOLO_POR_RESENHA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRATA):
		return false
	comprada = true
	return true

static func gorjeta_consolo() -> int:
	if comprada:
		return CONSOLO_POR_RESENHA
	return 0
