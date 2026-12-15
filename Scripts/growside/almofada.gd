extends RefCounted
class_name AlmofadaDoBanco

## Fatia 198: a almofada do banco de trás, comprada na Loja por
## R$250: a almofada bordada que a vó fez pro carro do compadre —
## encostada no banco da esquina, cada venda sai com +1 unidade de
## brisa. Fregues sentado no conforto leva mais um e nem reclama.

const PRECO_ALMOFADA := 250
const UNIDADE_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALMOFADA):
		return false
	comprada = true
	return true

static func extra_unidade() -> int:
	if comprada:
		return UNIDADE_EXTRA
	return 0
