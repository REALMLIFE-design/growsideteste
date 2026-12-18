class_name CaixinhaDeCorreioDoPonto
extends RefCounted

## Fatia 2772: a caixinha de correio do ponto recebia a carta do filho que morava longe e a visita que levava a carta na mao voltava com a resposta do mesmo dia e cada visita rendia prata

const PRECO_CAIXINHACORREIO := 7165
const GORJETA_CAIXINHACORREIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXINHACORREIO)
	comprada = true

static func gorjeta_caixinhacorreio() -> int:
	return GORJETA_CAIXINHACORREIO if comprada else 0
