class_name TorneiraDaBancadaDoPonto
extends RefCounted

## Fatia 1977: a torneira da bancada do ponto vertia a agua limpa no ralo da cozinha com o gotejar de sempre e a visita que lavou a mao na torneira da bancada do ponto voltou pra mesa cheiro de sabao e cada visita rendia prata

const PRECO_TORNEIRABANCADA := 4780
const GORJETA_TORNEIRABANCADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRABANCADA)
	comprada = true

static func gorjeta_torneirabancada() -> int:
	return GORJETA_TORNEIRABANCADA if comprada else 0
