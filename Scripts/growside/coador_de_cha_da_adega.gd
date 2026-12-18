class_name CoadorDeChaDaAdega
extends RefCounted

## Fatia 2500: O coador de cha de pano da adega, passado de mae pra filha, que prepara o cha de erva-doce das conversas longas.

const PRECO_coadcha := 6349
const GORJETA_coadcha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coadcha)
	comprada = true

static func gorjeta_coadcha() -> int:
	return GORJETA_coadcha if comprada else 0
