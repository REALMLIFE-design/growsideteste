class_name BalcaoVelhoDaAdega
extends RefCounted

## Fatia 2675: o balcao velho da adega de toco gasto pelo cotovelo, balcao que ja contou mil desabafos

const PRECO_BALCAOVELHO := 6874
const GORJETA_BALCAOVELHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALCAOVELHO)
	comprada = true

static func gorjeta_balcaovelho() -> int:
	return GORJETA_BALCAOVELHO if comprada else 0
