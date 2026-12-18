class_name PencadaDaBananaDaEsquina
extends RefCounted

## Fatia 3044: a pencada da banana da esquina pendurada no toldo amadureceu ao sol da manhã e a visita que escolheu a pencada da banana levou o cacho doce da semana e cada visita rendia prata

const PRECO_PENCADABANANA := 7981
const GORJETA_PENCADABANANA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENCADABANANA)
	comprada = true

static func gorjeta_pencadabanana() -> int:
	return GORJETA_PENCADABANANA if comprada else 0
