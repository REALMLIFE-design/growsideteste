class_name MoedinhaDaCarteira
extends RefCounted

## Moedinha da Carteira: R$210 na Loja do celular. A moedinha
## de sorte na carteira: cada venda aprovada na esquina rende
## +R$7 de troco que ninguém contou.

const PRECO_MOEDINHA := 210
const TROCO_POR_VENDA := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOEDINHA):
		return false
	comprada = true
	return true

static func troco() -> int:
	if comprada:
		return TROCO_POR_VENDA
	return 0
