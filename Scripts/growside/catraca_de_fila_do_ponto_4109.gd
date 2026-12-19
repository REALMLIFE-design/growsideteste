class_name CatracaDeFilaDoPontoLote4109
extends RefCounted

## Fatia 4109: Catraca de Fila do Ponto, O catraca de fila do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_FILA_DO_PONTO := 9772
const GORJETA_CATRACA_DE_FILA_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_FILA_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_fila_do_ponto() -> int:
	return GORJETA_CATRACA_DE_FILA_DO_PONTO if comprada else 0
