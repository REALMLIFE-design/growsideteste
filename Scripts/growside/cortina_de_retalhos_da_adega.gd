class_name CortinaDeRetalhosDaAdega
extends RefCounted

## Fatia 1390: a cortina de retalhos na porta da cozinha da adega contava a história de cada pano doado e o fregues que atravessava a cortina entrava na memória da casa e cada visita rendia prata

const PRECO_CORTINA := 3019
const GORJETA_CORTINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINA)
	comprada = true

static func gorjeta_cortina() -> int:
	return GORJETA_CORTINA if comprada else 0
