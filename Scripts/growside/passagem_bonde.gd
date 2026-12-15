extends RefCounted
class_name PassagemDoBonde

## Fatia 298: a passagem que o cobrador carimba no fim da noite,
## comprada no celular por R$220: bico de cobrador aprovado paga
## +R$14 a mais na volta pra casa.

const PRECO_PASSAGEM := 220
const EXTRA_POR_BICO := 14

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PASSAGEM):
		return false
	comprada = true
	return true

static func extra_bico() -> int:
	if comprada:
		return EXTRA_POR_BICO
	return 0
