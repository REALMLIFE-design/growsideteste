class_name CaramanchaoDaEsquina
extends RefCounted

## Fatia 2429: O caramanchao de viga na entrada da vila, tomado pela heranca que a dona Rosa plantou e a rua inteira rega em turnos.

const PRECO_caramanchao := 6136
const GORJETA_caramanchao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caramanchao)
	comprada = true

static func gorjeta_caramanchao() -> int:
	return GORJETA_caramanchao if comprada else 0
