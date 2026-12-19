class_name TorneirinhaDaPiaDoPonto
extends RefCounted

## Fatia 1412: a torneirinha da pia do ponto pingava a água da bica e a visita que lavava as mãos na torneirinha saia com o cheiro de sabão de coco da casa e cada visita rendia prata

const PRECO_TORNEIRINHA := 3085
const GORJETA_TORNEIRINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRINHA)
	comprada = true

static func gorjeta_torneirinha() -> int:
	return GORJETA_TORNEIRINHA if comprada else 0
