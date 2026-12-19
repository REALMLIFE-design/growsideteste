class_name GuicheDeBagagemDoPonto
extends RefCounted

## Fatia 3889: Guiche de Bagagem do Ponto, O guiche de bagagem do ponto registrava as malas da linha..

const PRECO_BAGAGEM_3889 := 9552
const GORJETA_BAGAGEM_3889 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAGAGEM_3889)
	comprada = true

static func gorjeta_bagagem_3889() -> int:
	return GORJETA_BAGAGEM_3889 if comprada else 0
