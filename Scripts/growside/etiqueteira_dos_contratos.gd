extends RefCounted
class_name EtiqueteiraDosContratos

## Fatia 551: a etiqueteira que carimba o nome do
## cliente na pasta do contrato, comprada por R$511:
## cada assinatura rende +R$11 da gorjeta do papel
## que ninguem troca de mao.

const PRECO_ETIQUETEIRA := 511
const GORJETA_ETIQUETEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ETIQUETEIRA):
		return false
	comprada = true
	return true

static func gorjeta_etiqueteira() -> int:
	if comprada:
		return GORJETA_ETIQUETEIRA
	return 0
