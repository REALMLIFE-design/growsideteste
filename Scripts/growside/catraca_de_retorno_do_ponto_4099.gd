class_name CatracaDeRetornoDoPontoLote4099
extends RefCounted

## Fatia 4099: Catraca de Retorno do Ponto, O catraca de retorno do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_RETORNO_DO_PONTO := 9762
const GORJETA_CATRACA_DE_RETORNO_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_RETORNO_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_retorno_do_ponto() -> int:
	return GORJETA_CATRACA_DE_RETORNO_DO_PONTO if comprada else 0
