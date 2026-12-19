class_name TorneiraDoAdega
extends RefCounted

## Fatia 3631: Torneira da Adega, A torneira da adega servia a agua fresquinha para a degustacao..

const PRECO_TORNEIRA := 9294
const GORJETA_TORNEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRA)
	comprada = true

static func gorjeta_torneira() -> int:
	return GORJETA_TORNEIRA if comprada else 0
