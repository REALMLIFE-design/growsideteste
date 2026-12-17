extends RefCounted
class_name CajuzinhoDaSede

## Fatia 842: cada visita rende +R$11
## o cajuzinho vermelho que a turma chupava devagar pra sede não voltar

const PRECO_CAJUZINHO := 1384
const GORJETA_CAJUZINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAJUZINHO):
		return false
	comprada = true
	return true

static func gorjeta_cajuzinho() -> int:
	if comprada:
		return GORJETA_CAJUZINHO
	return 0
