class_name PortaAbridorDoPonto
extends RefCounted

## Fatia 2427: O porta-abridor de latinha a imã na lateral da geladeira do ponto, que perdeu a tinta mas nunca perdeu um abridor.

const PRECO_portaabridor := 6130
const GORJETA_portaabridor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portaabridor)
	comprada = true

static func gorjeta_portaabridor() -> int:
	return GORJETA_portaabridor if comprada else 0
