extends RefCounted
class_name CopinhoDoEvento

## Fatia 465: o pacote de copinhos de refri que o menino
## revende na saída do evento, comprado por R$261: no fim
## de cada evento o último copinho rende +R$9 de gorjeta.

const PRECO_COPINHO := 261
const GORJETA_COPINHO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPINHO):
		return false
	comprada = true
	return true

static func gorjeta_copinho() -> int:
	if comprada:
		return GORJETA_COPINHO
	return 0
