class_name CatracaDeVolumesDoPontoLote4169
extends RefCounted

## Fatia 4169: Catraca de Volumes do Ponto, O catraca de volumes do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_VOLUMES_DO_PONTO := 9832
const GORJETA_CATRACA_DE_VOLUMES_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_VOLUMES_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_volumes_do_ponto() -> int:
	return GORJETA_CATRACA_DE_VOLUMES_DO_PONTO if comprada else 0
