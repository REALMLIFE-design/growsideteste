extends RefCounted
class_name LuvaDeJardinagem

## Fatia 138: a luva de jardinagem, comprada na Loja por R$200: com
## as maos protegidas do espinho e do calor da terra, o cuidador da
## gangue tira 2 de brisa por ciclo do rocado em vez de 1.

const PRECO_LUVA_JARDINAGEM := 200
const BRISA_COM_LUVA := 2
const BRISA_PADRAO := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA_JARDINAGEM):
		return false
	comprada = true
	return true

static func brisa_por_ciclo() -> int:
	if comprada:
		return BRISA_COM_LUVA
	return BRISA_PADRAO
