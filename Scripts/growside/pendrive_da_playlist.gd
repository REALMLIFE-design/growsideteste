extends RefCounted
class_name PendriveDaPlaylist

## Fatia 518: o pendrive de 8GB com a playlist gravada pelo
## Nino, comprado por R$412: cada corrida com o som tocando
## do pendrive rende +R$11 da gorjeta do passageiro animado.

const PRECO_PENDRIVE := 412
const GORJETA_PLAYLIST := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PENDRIVE):
		return false
	comprado = true
	return true

static func gorjeta_playlist() -> int:
	if comprado:
		return GORJETA_PLAYLIST
	return 0
