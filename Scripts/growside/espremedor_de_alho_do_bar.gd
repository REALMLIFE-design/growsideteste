class_name EspremedorDeAlhoDoBar
extends RefCounted

## Fatia 2628: o espremedor de alho pendurado na cozinha do bar, quem pede porcao ja sabe que o tempero e na hora

const PRECO_ESPREMEDORDEALHO := 6733
const GORJETA_ESPREMEDORDEALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPREMEDORDEALHO)
	comprada = true

static func gorjeta_espremedealho() -> int:
	return GORJETA_ESPREMEDORDEALHO if comprada else 0
