class_name CanecaTermicaDoPonto
extends RefCounted

## Fatia 3626: Caneca Termica do Ponto, A caneca termica do ponto de venda mantinha o cha quente ate o fim do trajeto..

const PRECO_TERMO := 9289
const GORJETA_TERMO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMO)
	comprada = true

static func gorjeta_termo() -> int:
	return GORJETA_TERMO if comprada else 0
