extends RefCounted
class_name DosadorDoOleo

## Fatia 728: cada venda rende +R$11
## o dosador que media a gota certa sem desperdicio

const PRECO_DOSADOR := 1042
const GORJETA_DOSADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DOSADOR):
		return false
	comprada = true
	return true

static func gorjeta_dosador() -> int:
	if comprada:
		return GORJETA_DOSADOR
	return 0
