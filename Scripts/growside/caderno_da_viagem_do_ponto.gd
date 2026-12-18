class_name CadernoDaViagemDoPonto
extends RefCounted

## Fatia 2877: o caderno da viagem do ponto anotava a linha e o horario da viagem do passageiro e a visita que conferia o caderno da viagem viajava com a passagem certa no bolso e cada visita rendia prata

const PRECO_CADERNOVIAGEM := 7480
const GORJETA_CADERNOVIAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADERNOVIAGEM)
	comprada = true

static func gorjeta_cadernoviagem() -> int:
	return GORJETA_CADERNOVIAGEM if comprada else 0
