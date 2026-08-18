

import UIKit

class DiccionarioVC: UIViewController {

    @IBOutlet weak var tabla: UITableView!
    @IBOutlet weak var buscador: UISearchBar!
    @IBOutlet weak var selectorTipo: UISegmentedControl!
    
    
    // Lista principal y secundaria
    var listaAnimales: [AnimalData] = []
    var listaFiltrada: [AnimalData] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Le decimos a la tabla que el alto de las celdas será dinámico
        tabla.rowHeight = UITableView.automaticDimension
        // Le damos una altura estimada de referencia para que el motor de renderizado haga sus cálculos
        tabla.estimatedRowHeight = 200
        
        // 1. Le decimos a la tabla y al buscador que esta clase los va a controlar
        tabla.dataSource = self
        tabla.delegate = self
        buscador.delegate = self
        
        // 2. Aquí llamaremos a la API en cuanto la pantalla cargue
        obtenerDatosDeLaAPI(esPerro: true)
    }
    
    
    @IBAction func cambioDeAnimal(_ sender: UISegmentedControl) {
        // Si el índice seleccionado es 0 (Perros), enviamos true. Si es 1 (Gatos), enviamos false.
                let seleccionoPerro = sender.selectedSegmentIndex == 0
                
                // Volvemos a consultar a la API con la nueva selección
                obtenerDatosDeLaAPI(esPerro: seleccionoPerro)
    }
    
    
    /*func obtenerDatosDeLaAPI(esPerro: Bool) {
            
            // 1. JSON Simulado (Mock Data) como si viniera de internet
            let jsonSimulado = """
            [
                {
                    "name": "Bulldog Inglés",
                    "life_span": "10 - 12 años",
                    "temperament": "Dócil, Amigable, Terco",
                    "origin": "Reino Unido",
                    "weight": { "metric": "18 - 23" },
                    "height": { "metric": "31 - 40" }
                },
                {
                    "name": "Husky Siberiano",
                    "life_span": "12 - 15 años",
                    "temperament": "Extrovertido, Alerta, Gentil",
                    "origin": "Siberia",
                    "weight": { "metric": "16 - 27" },
                    "height": { "metric": "50 - 60" }
                },
                {
                    "name": "Pastor Alemán",
                    "life_span": "9 - 13 años",
                    "temperament": "Leal, Curioso, Inteligente",
                    "origin": "Alemania",
                    "weight": { "metric": "22 - 40" },
                    "height": { "metric": "55 - 65" }
                }
            ]
            """
     
     
            
            // 2. Convertimos el texto a Data
            guard let data = jsonSimulado.data(using: .utf8) else { return }
            
            // 3. Usamos tu misma lógica de decodificación
            do {
                let decodificador = JSONDecoder()
                let animalesDescargados = try decodificador.decode([AnimalData].self, from: data)
                
                // 4. Pintamos la tabla
                DispatchQueue.main.async {
                    self.listaAnimales = animalesDescargados
                    self.listaFiltrada = animalesDescargados
                    self.tabla.reloadData()
                }
            } catch {
                print("Error en el Mock Data: \(error)")
            }
        }
     
     */
    
    // Función que hará la conexión HTTP

        func obtenerDatosDeLaAPI(esPerro: Bool) {
            
            // 1. Elegimos la URL dependiendo de si el usuario quiere perros o gatos
            let urlString = esPerro ? "https://api.thedogapi.com/v1/breeds" : "https://api.thecatapi.com/v1/breeds"
            
            // Convertimos el texto a una URL válida de iOS
            guard let url = URL(string: urlString) else { return }
            
            // 2. Creamos la tarea de descarga (se ejecuta en segundo plano)
            
            var request = URLRequest(url: url)
                    request.httpMethod = "GET"
                    
                    // 2. ¡Aquí agregamos la llave de acceso que pide la API!
                    // Reemplaza "TU_API_KEY_AQUI" con la llave real que te dieron en su página web
                    request.setValue("live_7mjzatJvbWspbefh5DwsJtLfZ7jRzEZHh2HEJNztfsqAakIZ0vfk2mbdXifcJ0Np", forHTTPHeaderField: "x-api-key")
            
            let tarea = URLSession.shared.dataTask(with: request) { [weak self] (data, response, error) in
                
                // Si no hay internet o falla el servidor, mostramos el error en consola
                if let error = error {
                    print("Error de conexión: \(error.localizedDescription)")
                    return
                }
                
                // Verificamos que el archivo JSON haya llegado correctamente
                guard let data = data else { return }
                
                if let jsonEnTexto = String(data: data, encoding: .utf8) {
                                print("📥 JSON Crudo de la API: \(jsonEnTexto)")
                            }
                
                do {
                                let decodificador = JSONDecoder()
                                let animalesDescargados = try decodificador.decode([AnimalData].self, from: data)
                                
                                DispatchQueue.main.async {
                                    self?.listaAnimales = animalesDescargados
                                    self?.listaFiltrada = animalesDescargados
                                    self?.tabla.reloadData()
                                }
                                
                            } catch let DecodingError.typeMismatch(type, context) {
                                print("❌ Error de tipo: Se esperaba \(type) en el campo: \(context.codingPath.last?.stringValue ?? "Desconocido")")
                            } catch let DecodingError.valueNotFound(value, context) {
                                print("❌ Valor nulo no esperado: \(value) en el campo: \(context.codingPath.last?.stringValue ?? "Desconocido")")
                            } catch let DecodingError.keyNotFound(key, context) {
                                print("❌ Llave no encontrada: \(key.stringValue)")
                            } catch let DecodingError.dataCorrupted(context) {
                                print("❌ JSON Corrupto: \(context.debugDescription)")
                            } catch {
                                print("❌ Error general: \(error.localizedDescription)")
                            }
            }
            
            // 5. ¡Muy importante! Esta línea da la orden de arrancar la tarea
            tarea.resume()
        }
         
         
}

// MARK: - Configuración de la Tabla
extension DiccionarioVC: UITableViewDelegate, UITableViewDataSource {
    
    // ¿Cuántas filas va a tener la tabla?
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // Siempre leemos de la lista filtrada (si no hay filtro, tendrá todos los animales)
        return listaFiltrada.count
    }
    
    // ¿Cómo se dibuja cada fila (celda)?
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 1. Instanciamos tu celda personalizada
        let celda = tabla.dequeueReusableCell(withIdentifier: "CeldaDiccionario", for: indexPath) as! DiccionarioTableViewCell
        
        // 2. Obtenemos el animal correspondiente a la fila actual
        let animal = listaFiltrada[indexPath.row]
        
        // 3. Pintamos los datos básicos (luego agregaremos la foto)
        celda.lblRaza.text = animal.name ?? "Desconocido"
        celda.lblEsperanzaVida.text = "Esperanza: \(animal.life_span ?? "-")"
        celda.lblOrigen.text = "Origen: \(animal.origin ?? "No registrado")"
        celda.lblTemperamento.text = animal.temperament ?? "Sin datos"
        
        // Unimos el peso métrico en un solo label
        celda.lblPesoAltura.text = "Peso: \(animal.weight?.metric ?? "-") kg"
        
        return celda
    }
}


// MARK: - Configuración del Buscador
extension DiccionarioVC: UISearchBarDelegate {
    
    // Esta función se dispara cada vez que el usuario teclea una letra
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        if searchText.isEmpty {
            // Si borró todo el texto, volvemos a mostrar la lista completa
            listaFiltrada = listaAnimales
        } else {
            // Filtramos la lista original buscando razas que contengan lo escrito
            listaFiltrada = listaAnimales.filter { animal in
                // Comparamos todo en minúsculas para que la búsqueda sea más exacta
                return animal.name?.lowercased().contains(searchText.lowercased()) ?? false
            }
        }
        
        // Actualizamos la tabla para que muestre solo los resultados filtrados
        tabla.reloadData()
    }
}


// MARK: - Modelos de Datos para la API
// Estas estructuras mapean exactamente los campos que devuelve The Dog/Cat API

struct AnimalData: Codable {
    //let id: String?
    let name: String?
    let life_span: String?
    let temperament: String?
    let origin: String?
    let weight: Medida?
    let height: Medida?
    let image: ImagenAnimal?
}

// Sub-estructura para acceder al peso y altura (que vienen anidados en el JSON)
struct Medida: Codable {
    let metric: String?
}

// Sub-estructura para extraer la URL de la fotografía
struct ImagenAnimal: Codable {
    let url: String?
}
