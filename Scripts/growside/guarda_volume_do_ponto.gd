class_name GuardaVolumeDoPonto
extends RefCounted

## Fatia 3666: Guarda Volume do Ponto, O guarda volume do ponto de venda guardava a bagagem do passageiro com seguranca..

const PRECO_BAGAGEM := 9329
const GORJETA_BAGAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAGAGEM)
	comprada = true

static func gorjeta_bagagem() -> int:
	return GORJETA_BAGAGEM if comprada else 0
