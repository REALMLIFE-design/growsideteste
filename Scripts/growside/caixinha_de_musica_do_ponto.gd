class_name CaixinhaDeMusicaDoPonto
extends RefCounted

## Fatia 2527: A caixinha de musica do ponto, de corda torta, que toca a mesma valsa ha trinta anos e a rua canta junto sem errar.

const PRECO_caixmusic := 6430
const GORJETA_caixmusic := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixmusic)
	comprada = true

static func gorjeta_caixmusic() -> int:
	return GORJETA_caixmusic if comprada else 0
