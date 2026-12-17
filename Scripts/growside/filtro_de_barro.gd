extends RefCounted
class_name FiltroDeBarro

## Fatia 485: o filtro de barro que a Vovó deixou no cantinho
## da sede, comprado por R$321: cada renda coletada com a
## água fresquinha do filtro rende +R$10 do copo bem servido.

const PRECO_FILTRO := 321
const COFINHO_FILTRO := 10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_FILTRO):
		return false
	comprado = true
	return true

static func cofinho_filtro() -> int:
	if comprado:
		return COFINHO_FILTRO
	return 0
