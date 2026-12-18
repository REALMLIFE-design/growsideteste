class_name LampiaoDoAdego
extends RefCounted

## Fatia 2830: o lampiao do adego acesa na mesa do fundo contava as historias da noite e a visita que sentava na mesa do lampiao ficava ate a ultima gota do vinho e cada visita rendia prata

const PRECO_LAMPIAOADEGO := 7339
const GORJETA_LAMPIAOADEGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIAOADEGO)
	comprada = true

static func gorjeta_lampiaoadego() -> int:
	return GORJETA_LAMPIAOADEGO if comprada else 0
