extends RefCounted
class_name EsponjaDeAco

## Fatia 159: a palha de aço da vó, comprada na Loja por R$190: o
## pacotinho que a vó guarda em cima da geladeira — esfregar muro,
## lataria e balde fica raiz: com a luva de couro, a faxina esfrega
## 28 de Calor em vez de 20. Lavar malandro é do ofício da vó.

const PRECO_ESPONJA := 190
const BONUS_ESPONJA := 8.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPONJA):
		return false
	comprada = true
	return true

static func calor_extra() -> float:
	if comprada:
		return BONUS_ESPONJA
	return 0.0
