class_name RasteloDeSementeirasDoQuintal
extends RefCounted

## Fatia 3792: Rastelo de Sementeiras do Quintal, O rastelo de sementeiras do quintal nivelava a base das sementeiras..

const PRECO_SEMENTEIRAS := 9455
const GORJETA_SEMENTEIRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SEMENTEIRAS)
	comprada = true

static func gorjeta_sementeiras() -> int:
	return GORJETA_SEMENTEIRAS if comprada else 0
