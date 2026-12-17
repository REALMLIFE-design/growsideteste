extends RefCounted
class_name CopaDaDona

## Copa da Dona: R$230 na Loja do celular. A copa de cristal da
## Dona Sol: cada visita entregue no salão VIP rende +R$10 de
## brindinho junto com o pacote — fregues fina paga fino.

const PRECO_COPA := 230
const BRINDE_POR_ENTREGA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPA):
		return false
	comprada = true
	return true

static func brindinho() -> int:
	if comprada:
		return BRINDE_POR_ENTREGA
	return 0
