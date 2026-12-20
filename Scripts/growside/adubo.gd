extends RefCounted
class_name AduboDoPeixeiro

## O Seu Peixeiro da feira guarda sobra de peixe e vende pro Levi
## baratinho: o melhor adubo da quebrada. Upgrade de R$180 na Loja
## do celular: cada colheita do quintal rende +1 brisa — o côvado
## cresce mais forte com cheiro de mar.

const PRECO_ADUBO := 180

static var ativo := false

static func comprar() -> bool:
	if ativo:
		return false
	if not Grana.gastar(PRECO_ADUBO):
		return false
	ativo = true
	return true

static func brisa_extra() -> int:
	if ativo:
		return 1
	return 0
