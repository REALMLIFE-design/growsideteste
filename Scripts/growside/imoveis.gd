extends RefCounted
class_name Imoveis

# Catalogo de propriedades: id, nome, regiao, preco, garagem, spawn
const PROPRIEDADES := [
	{"id":1,"nome":"Trailer Salton Sea","regiao":"Deserto","preco":18000,"garagem":1,"spawn":Vector3(0,0,-9)},
	{"id":2,"nome":"Casa terrea Compton","regiao":"Quebrada","preco":35000,"garagem":1,"spawn":Vector3(2.8,0,-5)},
	{"id":3,"nome":"Geminada Baltimore","regiao":"Quebrada","preco":42000,"garagem":0,"spawn":Vector3(-2.8,0,-5)},
	{"id":4,"nome":"Estudio Bronx","regiao":"Centro","preco":55000,"garagem":0,"spawn":Vector3(0,0,4)},
	{"id":5,"nome":"Galpao Detroit","regiao":"Rust District","preco":60000,"garagem":2,"spawn":Vector3(9,0,11)},
	{"id":6,"nome":"Suburbio Pasadena","regiao":"Suburbio","preco":120000,"garagem":2,"spawn":Vector3(-4,0,6)},
	{"id":7,"nome":"Condominio Atlanta","regiao":"Suburbio","preco":135000,"garagem":2,"spawn":Vector3(4,0,6)},
	{"id":8,"nome":"Sobrado Chicago","regiao":"Suburbio","preco":150000,"garagem":2,"spawn":Vector3(-6,0,8)},
	{"id":9,"nome":"Cabana Big Bear","regiao":"Montanhas","preco":165000,"garagem":2,"spawn":Vector3(10,0,1)},
	{"id":10,"nome":"Casa lago Tahoe","regiao":"Lago","preco":190000,"garagem":2,"spawn":Vector3(9,0,-2)},
	{"id":11,"nome":"Loft Brooklyn","regiao":"Downtown","preco":260000,"garagem":2,"spawn":Vector3(-4,0,12)},
	{"id":12,"nome":"Terraco Chicago","regiao":"Downtown","preco":310000,"garagem":3,"spawn":Vector3(4,0,12)},
	{"id":13,"nome":"Frente-mar Venice","regiao":"Orla","preco":380000,"garagem":3,"spawn":Vector3(-10,0,-2)},
	{"id":14,"nome":"Cobertura SF","regiao":"Downtown","preco":450000,"garagem":4,"spawn":Vector3(0,0,14)},
	{"id":15,"nome":"Praia Malibu","regiao":"Orla","preco":900000,"garagem":4,"spawn":Vector3(-10,0,-6)},
	{"id":16,"nome":"Marina Miami","regiao":"Porto","preco":1100000,"garagem":4,"spawn":Vector3(-11,0,6)},
	{"id":17,"nome":"Penthouse Downtown","regiao":"Downtown","preco":1500000,"garagem":6,"spawn":Vector3(0,0,16)},
	{"id":18,"nome":"Colinas Hollywood","regiao":"Montanhas","preco":2500000,"garagem":10,"spawn":Vector3(-6,0,11)},
	{"id":19,"nome":"Beverly Hills classica","regiao":"Suburbio","preco":3200000,"garagem":8,"spawn":Vector3(6,0,8)},
	{"id":20,"nome":"Rancho Texas","regiao":"Montanhas","preco":4000000,"garagem":12,"spawn":Vector3(12,0,1)},
]

static var compradas: Array[int] = []

static func listar() -> Array:
	return PROPRIEDADES

static func obter(id: int) -> Dictionary:
	for p in PROPRIEDADES:
		if p["id"] == id:
			return p
	return {}

static func comprar(id: int) -> bool:
	var p := obter(id)
	if p.is_empty():
		return false
	if compradas.has(id):
		return false
	if not Grana.gastar(int(p["preco"])):
		return false
	compradas.append(id)
	return true

static func eh_comprada(id: int) -> bool:
	return compradas.has(id)

static func spawns() -> Array[Vector3]:
	var out: Array[Vector3] = []
	for id in compradas:
		var p := obter(id)
		if not p.is_empty():
			out.append(p["spawn"])
	if out.is_empty():
		out.append(Vector3(0,0,-45)) # spawn padrao quebrada
	return out

static func total_garagens() -> int:
	var total := 0
	for id in compradas:
		var p := obter(id)
		if not p.is_empty():
			total += int(p["garagem"])
	return total
