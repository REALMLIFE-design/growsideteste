class_name GavetaDoChefe
extends RefCounted

## Gaveta do Chefe: R$270 na Loja do celular. A gaveta arrumada
## do chefe: cada contrato cumprido rende +R$22 de gratidão
## direto na carteira.

const PRECO_GAVETA := 270
const GRATIDAO_POR_CONTRATO := 22

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAVETA):
		return false
	comprada = true
	return true

static func gratidao() -> int:
	if comprada:
		return GRATIDAO_POR_CONTRATO
	return 0
