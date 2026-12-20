extends RefCounted
class_name BandeirolaVizinho

## Fatia 332: a bandeirola colorida que a vizinhanga varre na porta
## quando a temporada vira, comprada no celular por R$210: na virada
## de cada temporada a rua ganha a festa do enfeite e o Levi recebe
## o caixinha dos vizinhos.

const PRECO_BANDEIROLA := 210
const CAIXINHA_POR_TEMPORADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEIROLA):
		return false
	comprada = true
	return true

static func caixinha_vizinho() -> int:
	if comprada:
		return CAIXINHA_POR_TEMPORADA
	return 0
