class_name CatracaDeAcessoDoPonto
extends RefCounted

## Fatia 3959: Catraca de Acesso do Ponto, A catraca de acesso do ponto controlava os passageiros da linha..

const PRECO_CATRACA_ACESSO := 9622
const GORJETA_CATRACA_ACESSO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_ACESSO)
	comprada = true

static func gorjeta_catraca_acesso() -> int:
	return GORJETA_CATRACA_ACESSO if comprada else 0
