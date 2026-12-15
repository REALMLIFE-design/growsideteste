extends RefCounted
class_name SinoDaPorta

## Sino da porta: R$250 na Loja do celular. Um sininho de balcao
## na porta do Smoke Way: o barulhinho chama quem passa na calçada
## — 15% de chance de cada venda do ponto vir venda dupla, o
## fregues de tras ja entra levando o dele.

const PRECO_SINO := 250
const CHANCE_DUPLA := 0.15

static var comprado := false
static var duplas := 0

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_SINO):
		return false
	comprado = true
	return true

static func venda_dupla() -> bool:
	# Fatia 163 (Badalo Grande): o badalo grande grita mais alto.
	if comprado and randf() < CHANCE_DUPLA + BadaloGrande.chance_extra() + CopoDoDoseDupla.chance_extra() + CampainhaDoSino.chance_extra(): # Fatia 239: o segundo sininho grita junto
		duplas += 1
		return true
	return false
