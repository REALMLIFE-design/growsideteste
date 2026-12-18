class_name DiarinhaDeContasDaAdega
extends RefCounted

## Fatia 1385: a diarinha de contas no balcão da adega fechava o dia no caderno de capa dura e o fregues fiado que aparecia pra pagar virava nome riscado com orgulho e cada visita rendia prata

const PRECO_DIARINHA := 3004
const GORJETA_DIARINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DIARINHA)
	comprada = true

static func gorjeta_diarinha() -> int:
	return GORJETA_DIARINHA if comprada else 0
