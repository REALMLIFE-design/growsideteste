class_name PulseiraDoAniversario
extends RefCounted

## Pulseira do Aniversário: R$240 na Loja do celular. A pulseira
## piscante do aniversariante: cada venda fechada no baile rende
## +R$10 de cortejo, porque a galera abraça quem tá de brilho.

const PRECO_PULSEIRA := 240
const CORTEJO_POR_VENDA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PULSEIRA):
		return false
	comprada = true
	return true

static func cortejo() -> int:
	if comprada:
		return CORTEJO_POR_VENDA
	return 0
