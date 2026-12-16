extends RefCounted
class_name IsqueiroDaBanca

## Fatia 381: o isqueiro de chama firme que fica do lado da caixa
## da banca, comprado no celular por R$230: fregues que precisa
## acender um senta, conversa, compra de novo — e cada venda rende
## a gorjeta da chama firme.

const PRECO_ISQUEIRO := 230
const GORJETA_CHAMA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ISQUEIRO):
		return false
	comprada = true
	return true

static func gorjeta_chama() -> int:
	if comprada:
		return GORJETA_CHAMA
	return 0
