class_name PortaDeRedeDoQuintal
extends RefCounted

## Fatia 2441: A porta de rede na varanda do quintal, que range um pedido de calma cada vez que alguem entra e ninguem nunca resiste a uma soneca.

const PRECO_portarede := 6172
const GORJETA_portarede := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portarede)
	comprada = true

static func gorjeta_portarede() -> int:
	return GORJETA_portarede if comprada else 0
