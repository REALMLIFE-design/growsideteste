class_name AdesivoDoPonto
extends RefCounted

## Fatia 1817: o adesivo do ponto colava o selo da casa no saco da compra e a visita que ganhava o adesivo do ponto espalhava a marca na porta do carro e cada visita rendia prata

const PRECO_adesivo := 4300
const GORJETA_adesivo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_adesivo)
	comprada = true

static func gorjeta_adesivo() -> int:
	return GORJETA_adesivo if comprada else 0
