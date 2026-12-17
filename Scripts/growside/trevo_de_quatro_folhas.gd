extends RefCounted
class_name TrevoDeQuatroFolhas

## Fatia 487: o trevo de quatro folhas que a madrinha prensou
## na carteira do azar, comprado por R$323: cada coroa consolada
## com o trevo na carteira rende +R$10 do azar bem agasalhado.

const PRECO_TREVO := 323
const CONSOLONHO_TREVO := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_TREVO):
		return false
	comprado = true
	return true

static func consolo_trevo() -> int:
	if comprado:
		return CONSOLONHO_TREVO
	return 0
