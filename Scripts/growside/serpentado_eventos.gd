extends RefCounted
class_name SerpentadoEventos

## Fatia 628: o serpentado que a tia
## guardava pra reveal, comprado
## por R$742: cada visita rende +R$11
## da surpresa que ninguem
## viu.

const PRECO_SERPENTADO := 742
const GORJETA_SERPENTADO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SERPENTADO):
		return false
	comprada = true
	return true

static func gorjeta_serpentado() -> int:
	if comprada:
		return GORJETA_SERPENTADO
	return 0
