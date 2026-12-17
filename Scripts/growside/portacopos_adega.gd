extends RefCounted
class_name PortaCoposDaAdega

## Fatia 360: o porta copos que o Nino pregou na frente do isopor,
## comprado no celular por R$220: o bebum apoia a gelada sem derrubar
## e cada gelada vendida rende a gorjeta do apoio.

const PRECO_PORTACOPOS := 220
const GORJETA_POR_GELADA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PORTACOPOS):
		return false
	comprada = true
	return true

static func apoiador_gelada() -> int:
	if comprada:
		return GORJETA_POR_GELADA
	return 0
