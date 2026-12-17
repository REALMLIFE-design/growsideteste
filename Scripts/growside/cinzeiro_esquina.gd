extends RefCounted
class_name CinzeiroDaEsquina

## Fatia 428: o cinzeiro de lata que o Zé atravessado consertou,
## comprado no celular por R$225: com a brasa batendo no cinzeiro
## certo, cada venda tremida rende +R$12 de desconto da paz na quadra.

const PRECO_CINZEIRO := 225
const DESCONTO_CINZEIRO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CINZEIRO):
		return false
	comprada = true
	return true

static func desconto_paz() -> int:
	if comprada:
		return DESCONTO_CINZEIRO
	return 0
