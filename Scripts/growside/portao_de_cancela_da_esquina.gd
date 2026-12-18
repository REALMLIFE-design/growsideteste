class_name PortaoDeCancelaDaEsquina
extends RefCounted

## Fatia 2544: O portao de cancela da esquina, que abre na feira e fecha no jogo, marcando o ritmo da rua sem relógio.

const PRECO_portcancela := 6481
const GORJETA_portcancela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portcancela)
	comprada = true

static func gorjeta_portcancela() -> int:
	return GORJETA_portcancela if comprada else 0
