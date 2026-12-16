extends RefCounted
class_name JardineiraDaVovó

## Fatia 429: a jardineirinha de barro que a vó fez no forno do quintal,
## comprada no celular por R$230: com o pé plantado na jardineira certa,
## cada colheita rende +R$11 de gorjeta do matinho bem acomodado.

const PRECO_JARDINEIRA := 230
const GORJETA_JARDINEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_JARDINEIRA):
		return false
	comprada = true
	return true

static func gorjeta_jardineira() -> int:
	if comprada:
		return GORJETA_JARDINEIRA
	return 0
