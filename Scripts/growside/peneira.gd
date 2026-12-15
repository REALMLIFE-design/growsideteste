extends RefCounted
class_name PeneiraDeTela

## Peneira de tela: R$600 na Loja do celular. A peneira de tela fina
## que o compadre adapta na panela — com ela, o refino nao perde nada
## no caminho: 2 de brisa ja viram 1 oleo, em vez dos 3 de sempre.

const PRECO_PENEIRA := 600
const BRISA_COM_PENEIRA := 2
const BRISA_PADRAO := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PENEIRA):
		return false
	comprada = true
	return true

static func brisa_por_oleo() -> int:
	if comprada:
		return BRISA_COM_PENEIRA
	return BRISA_PADRAO
