class_name DepositoDoPonto
extends RefCounted

## Fatia 3696: Deposito do Ponto, O deposito do ponto de venda estocava os materiais de limpeza da plataforma..

const PRECO_ESTOCAGEM := 9359
const GORJETA_ESTOCAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTOCAGEM)
	comprada = true

static func gorjeta_estocagem() -> int:
	return GORJETA_ESTOCAGEM if comprada else 0
