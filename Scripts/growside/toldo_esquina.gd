extends RefCounted
class_name ToldoDaEsquina

## Fatia 307: o toldo de lona que o Levi amarra no poste da esquina,
## comprado no celular por R$270: venda aprovada na sombra do toldo
## rende +R$10 de gorjeta que o fregues deixa por pity.

const PRECO_TOLDO := 270
const GORJETA_POR_VENDA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOLDO):
		return false
	comprada = true
	return true

static func gorjeta_venda() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
