class_name CiscoDeLenhaDoQuintal
extends RefCounted

## Fatia 2476: O cisco de lenha empilhado do quintal, que acende a chapa do cafe da manha e guarda a umidade da chuva de julho.

const PRECO_cisclenha := 6277
const GORJETA_cisclenha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cisclenha)
	comprada = true

static func gorjeta_cisclenha() -> int:
	return GORJETA_cisclenha if comprada else 0
