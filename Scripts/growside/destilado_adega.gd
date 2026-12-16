extends RefCounted
class_name DestiladoDaAdega

## Fatia 726: cada venda rende +R$11
## o destilado que a roda inteira reconhecia pelo nome

const PRECO_DESTILADO := 1036
const GORJETA_DESTILADO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DESTILADO):
		return false
	comprada = true
	return true

static func gorjeta_destilado() -> int:
	if comprada:
		return GORJETA_DESTILADO
	return 0
