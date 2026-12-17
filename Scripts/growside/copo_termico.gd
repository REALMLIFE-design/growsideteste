extends RefCounted
class_name CopoTermicoDoBaile

## Fatia 199: o copo térmico do baile, comprado na Loja por R$260:
## o copo de alumínio que mantém a brisa gelada até o fim da dança —
## junto com o copo do pandão, a brisa premium do baile paga 30% a
## mais em vez de 20%. Brisa gelada ate a ultima musica.

const PRECO_COPO := 260
const BONUS_EXTRA := 0.1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPO):
		return false
	comprada = true
	return true

static func bonus_extra() -> float:
	if comprada:
		return BONUS_EXTRA
	return 0.0
