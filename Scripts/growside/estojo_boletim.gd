extends RefCounted
class_name EstojoDoBoletim

## Fatia 660: cada visita rende +R$11
## o estojo que ninguem devolvia emprestado

const PRECO_ESTOJO := 838
const GORJETA_ESTOJO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTOJO):
		return false
	comprada = true
	return true

static func gorjeta_estojo() -> int:
	if comprada:
		return GORJETA_ESTOJO
	return 0
