extends RefCounted
class_name LustreDoVip

## Fatia 588: o lustre de cristal que joga
## bolinha de luz no teto, comprado por
## R$622: cada visita rende +R$11 do
## fregues que achou o brilho de festa.

const PRECO_LUSTRE := 622
const GORJETA_LUSTRE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUSTRE):
		return false
	comprada = true
	return true

static func gorjeta_lustre() -> int:
	if comprada:
		return GORJETA_LUSTRE
	return 0
