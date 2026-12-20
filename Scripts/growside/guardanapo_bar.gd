extends RefCounted
class_name GuardanapoDoBar

## Fatia 410: o guardanapo de papel grosso que o Levi deixa na mesinha
## do bar, comprado no celular por R$220: freguesia limpa rende a
## gorjeta do guardanapo a cada venda de óleo no bar.

const PRECO_GUARDANAPO := 220
const GORJETA_MESINHA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDANAPO):
		return false
	comprada = true
	return true

static func gorjeta_mesinha() -> int:
	if comprada:
		return GORJETA_MESINHA
	return 0
