class_name MarcadorDeVagaDaEsquina
extends RefCounted

## Fatia 1514: o marcador de pneu pintado na esquina reservava a vaga do caminhão da feira e a visita que respeitava o marcador recebia a banana do feirante de brinde e cada visita rendia prata

const PRECO_marcadorvaga := 3391
const GORJETA_marcadorvaga := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_marcadorvaga)
	comprada = true

static func gorjeta_marcadorvaga() -> int:
	return GORJETA_marcadorvaga if comprada else 0
