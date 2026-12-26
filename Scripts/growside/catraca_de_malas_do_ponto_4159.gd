class_name CatracaDeMalasDoPontoLote4159
extends RefCounted

## Fatia 4159: Catraca de Malas do Ponto, O catraca de malas do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_MALAS_DO_PONTO := 9822
const GORJETA_CATRACA_DE_MALAS_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_MALAS_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_malas_do_ponto() -> int:
	return GORJETA_CATRACA_DE_MALAS_DO_PONTO if comprada else 0
