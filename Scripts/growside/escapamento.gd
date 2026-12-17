extends RefCounted
class_name EscapamentoRasgado

## Fatia 174: o escapamento rasgado, comprado na Loja por R$220: o
## cano cortado que o mecânico da garagem garante que "rendeu na
## pista" — com o kit do nitro no painel, o ronco responde junto: a
## força do motor sobe pra 100 em vez de 85. Ronco gasto, carro novo.

const PRECO_ESCAPAMENTO := 220
const FORCA_EXTRA := 15.0

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_ESCAPAMENTO):
		return false
	comprado = true
	return true

static func forca_extra() -> float:
	if comprado:
		return FORCA_EXTRA
	return 0.0
