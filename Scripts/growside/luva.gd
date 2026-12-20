extends RefCounted
class_name LuvaDeCouro

## Luva de couro: R$230 na Loja do celular. As luvas que o encanador
## do bloco aposenta e deixa pro Levi — esfregar muro, lataria e
## balde fica profissional: a faxina tira 20 de Calor em vez de 12.

const PRECO_LUVA := 230
const CALOR_REMOVIDO_LUVA := 20.0
const CALOR_REMOVIDO_PADRAO := 12.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA):
		return false
	comprada = true
	return true

static func calor_removido() -> float:
	# Fatia 159 (Palha de Aço da Vó): com a palha de aço, a faxina esfrega mais.
	if comprada:
		return CALOR_REMOVIDO_LUVA + EsponjaDeAco.calor_extra()
	return CALOR_REMOVIDO_PADRAO
