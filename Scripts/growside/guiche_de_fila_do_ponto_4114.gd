class_name GuicheDeFilaDoPontoLote4114
extends RefCounted

## Fatia 4114: Guiche de Fila do Ponto, O guiche de fila do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_FILA_DO_PONTO := 9777
const GORJETA_GUICHE_DE_FILA_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_FILA_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_fila_do_ponto() -> int:
	return GORJETA_GUICHE_DE_FILA_DO_PONTO if comprada else 0
