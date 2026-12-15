extends RefCounted
class_name KitDoNitro

## Fatia 140: o kit do nitro, comprado na Loja por R$260: cano
## escondido no porta-mala, botao vermelho no painel — o motor turbo
## do carro empurra força 85 em vez de 65 na estrada.

const PRECO_NITRO := 260
const FORCA_COM_NITRO := 85.0
const FORCA_PADRAO := 65.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_NITRO):
		return false
	comprada = true
	return true

static func forca_motor() -> float:
	if comprada:
		return FORCA_COM_NITRO
	return FORCA_PADRAO
