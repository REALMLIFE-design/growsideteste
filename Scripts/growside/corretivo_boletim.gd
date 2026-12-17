extends RefCounted
class_name CorretivoDoBoletim

## Fatia 621: o corretivo que apaga
## o erro da letra seca, comprado
## por R$721: cada visita rende +R$11
## da nota que volta
## limpa.

const PRECO_CORRETIVO := 721
const GORJETA_CORRETIVO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORRETIVO):
		return false
	comprada = true
	return true

static func gorjeta_corretivo() -> int:
	if comprada:
		return GORJETA_CORRETIVO
	return 0
