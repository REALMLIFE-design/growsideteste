class_name TorresmoDoCaldoDoBar
extends RefCounted

## Fatia 3293: Torresmo pururucado servido junto do caldo no bar, crocante que estala de longe.

const PRECO_TORRESMOCALDO := 8728
const GORJETA_TORRESMOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORRESMOCALDO)
	comprada = true

static func gorjeta_gorjeta_torresmocaldo() -> int:
	return GORJETA_TORRESMOCALDO if comprada else 0
