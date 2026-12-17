extends RefCounted
class_name VentosaDoPainel

## Fatia 522: a ventosa de silicone que segura o celular no
## painel do carro, comprada por R$424: cada som instalado com
## o celular fixo na ventosa rende +R$11 da gorjeta do GPS
## na altura do olho.

const PRECO_VENTOSA := 424
const GORJETA_VENTOSA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VENTOSA):
		return false
	comprada = true
	return true

static func gorjeta_ventosa() -> int:
	if comprada:
		return GORJETA_VENTOSA
	return 0
