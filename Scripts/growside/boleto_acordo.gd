class_name BoletoDoAcordo
extends RefCounted

## Boleto do Acordo: R$230 na Loja do celular. O boleto de casa no
## caderninho do fiado: pagar o empréstimo em dia devolve +R$18
## de troco pro bolso.

const PRECO_BOLETO := 230
const TROCO_EM_DIA := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BOLETO):
		return false
	comprada = true
	return true

static func troco(em_dia: bool) -> int:
	if comprada and em_dia:
		return TROCO_EM_DIA
	return 0
