class_name PeneiraDeFarinhaDaAdega
extends RefCounted

## Fatia 2600: peneira de taqua pendurada na cozinha da adega

const PRECO_PENEFARINHA := 6649
const GORJETA_PENEFARINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEFARINHA)
	comprada = true

static func gorjeta_penefarinha() -> int:
	return GORJETA_PENEFARINHA if comprada else 0
