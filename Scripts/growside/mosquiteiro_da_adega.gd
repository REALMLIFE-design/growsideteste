class_name MosquiteiroDaAdega
extends RefCounted

## Fatia 2555: O mosquiteiro da adega, de tela remendada, que guarda a mesa de Outside: nenhuma mosca passa e nenhum vento falta.

const PRECO_mosquit := 6514
const GORJETA_mosquit := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mosquit)
	comprada = true

static func gorjeta_mosquit() -> int:
	return GORJETA_mosquit if comprada else 0
