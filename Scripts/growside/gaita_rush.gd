class_name GaitaDoRush
extends RefCounted

## Gaita do Rush: R$220 na Loja do celular. A gaita de boca
## pendurada no pescoço: enquanto o rush estoura na cidade,
## cada venda fechada na esquina rende +R$12 de dedilhado.

const PRECO_GAITA := 220
const DEDILHADO_POR_VENDA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAITA):
		return false
	comprada = true
	return true

static func dedilhado() -> int:
	if comprada and Eventos.ativo("rush"):
		return DEDILHADO_POR_VENDA
	return 0
