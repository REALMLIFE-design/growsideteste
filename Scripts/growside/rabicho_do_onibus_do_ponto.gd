class_name RabichoDoOnibusDoPonto
extends RefCounted

## Fatia 2802: o rabicho do onibus do ponto era o cabide de corda do aviso do itinerario e a visita que olhava o rabicho do aviso conferia a linha da tarde no papel amarelado e cada visita rendia prata

const PRECO_RABICHO := 7255
const GORJETA_RABICHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RABICHO)
	comprada = true

static func gorjeta_rabicho() -> int:
	return GORJETA_RABICHO if comprada else 0
