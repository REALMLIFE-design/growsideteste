extends RefCounted
class_name ToalhaDoIsopor

## Fatia 194: a toalha do isopor, comprada na Loja por R$230: a
## toalha de churrasco que a vó bordou com "Smoke Way" — enrolada
## no isopor, cada pacote da adega rende +1 gelada. Gelo que não
## respira dura a festa inteira.

const PRECO_TOALHA := 230
const GELADA_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOALHA):
		return false
	comprada = true
	return true

static func gelada_extra() -> int:
	if comprada:
		return GELADA_EXTRA
	return 0
