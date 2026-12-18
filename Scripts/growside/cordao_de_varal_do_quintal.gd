class_name CordãoDeVaralDoQuintal
extends RefCounted

## Fatia 1411: o cordão de varal esticado entre o morro do quintal virava bandeira da festa junina e a visita que chegava debaixo das bandeirinhas já entrava na quadrilha e cada visita rendia prata

const PRECO_CORDAO := 3082
const GORJETA_CORDAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAO)
	comprada = true

static func gorjeta_cordao() -> int:
	return GORJETA_CORDAO if comprada else 0
