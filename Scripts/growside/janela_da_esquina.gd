class_name JanelaDaEsquina
extends RefCounted

## Fatia 2684: a janela da esquina de par de portao, janela da dona que saudava o carro das nove sem falta

const PRECO_JANELA := 6901
const GORJETA_JANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JANELA)
	comprada = true

static func gorjeta_janela() -> int:
	return GORJETA_JANELA if comprada else 0
