class_name ExtintorDoPonto
extends RefCounted

## Fatia 3636: Extintor do Ponto, O extintor do ponto de venda ficava pronto para qualquer emergencia na plataforma..

const PRECO_SEGURANCA := 9299
const GORJETA_SEGURANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SEGURANCA)
	comprada = true

static func gorjeta_seguranca() -> int:
	return GORJETA_SEGURANCA if comprada else 0
