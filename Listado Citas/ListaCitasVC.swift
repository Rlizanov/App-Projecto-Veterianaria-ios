import UIKit
import FirebaseFirestore
import FirebaseAuth

// 1. Estructura ligera para recibir los datos de las citas
struct CitaModelo {
    let idDocumento: String
    let nombreMascota: String
    let nombreDueno: String
    let motivoCita: String
    let atendido: Bool
    let fecha: Date?
}

class ListaCitasVC: UIViewController {

    // Asegúrate de conectar este IBOutlet a tu TableView en el Storyboard
  
    @IBOutlet weak var tablaCitas: UITableView!
    
    var listaCitas = [CitaModelo]()
    let db = Firestore.firestore()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tablaCitas.delegate = self
        tablaCitas.dataSource = self
        
        tablaCitas.rowHeight = UITableView.automaticDimension
        tablaCitas.estimatedRowHeight = 85 // Un valor aproximado para ayudar a iOS a calcular
        
        // Estilo general para la tabla
        tablaCitas.backgroundColor = UIColor.systemGroupedBackground
        tablaCitas.separatorStyle = .singleLine
    }
    
    // Usamos viewWillAppear para que se recargue cada vez que entras a la pantalla
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        leerCitas()
    }
    
    func leerCitas() {
        // 1. Obtenemos el ID del veterinario logueado
        guard let idVeterinario = Auth.auth().currentUser?.uid else { return }
        
        // 2. Buscamos en la colección "citas" SOLO las que pertenecen a este doctor
        db.collection("citas")
          .whereField("idVeterinario", isEqualTo: idVeterinario)
          .getDocuments { (querySnapshot, error) in
            
            if let error = error {
                print("Error al leer las citas de Firebase: \(error.localizedDescription)")
                return
            }
            
            self.listaCitas.removeAll()
            
            // 3. Recorremos los documentos descargados
            for documento in querySnapshot!.documents {
                let datos = documento.data()
                
                let mascota = datos["nombreMascota"] as? String ?? "Sin nombre"
                let dueno = datos["nombreDueno"] as? String ?? "Desconocido"
                let motivo = datos["motivoCita"] as? String ?? "Sin especificar"
                let estadoAtendido = datos["atendido"] as? Bool ?? false
                
                let fechaFirebase = datos["fecha"] as? Timestamp
                let fechaReal = fechaFirebase?.dateValue()
                
                let nuevaCita = CitaModelo(idDocumento: documento.documentID,
                                           nombreMascota: mascota,
                                           nombreDueno: dueno,
                                           motivoCita: motivo,
                                           atendido: estadoAtendido,
                                            fecha: fechaReal)
                
                self.listaCitas.append(nuevaCita)
            }
            
            // 4. Refrescamos la interfaz gráfica en el hilo principal
            DispatchQueue.main.async {
                print("Citas recuperadas de Firebase: \(self.listaCitas.count)")
                self.tablaCitas.reloadData()
            }
        }
    }
}

// MARK: - Configuración de la Tabla
extension ListaCitasVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaCitas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

            let celda = tableView.dequeueReusableCell(withIdentifier: "celdaCita", for: indexPath)
            let cita = listaCitas[indexPath.row]
            
            // 1. Formateamos la fecha
            var textoFecha = "Sin fecha programada"
            if let fechaCita = cita.fecha {
                let formateador = DateFormatter()
                formateador.dateStyle = .medium
                formateador.timeStyle = .short
                formateador.locale = Locale(identifier: "es_PE")
                textoFecha = formateador.string(from: fechaCita)
            }
            
            // --- 2. USAMOS LA NUEVA CONFIGURACIÓN MODERNA DE APPLE ---
            var configuracion = celda.defaultContentConfiguration()
            
            // Configuración del Título (Mascota)
            configuracion.text = cita.nombreMascota
            configuracion.textProperties.font = UIFont.boldSystemFont(ofSize: 17)
            configuracion.textProperties.color = UIColor.systemIndigo
            
            // Armamos el texto del subtítulo dependiendo de si fue atendido
            var textoSecundario = "\(textoFecha)\n Dueño: \(cita.nombreDueno) | Motivo: \(cita.motivoCita)"
            if cita.atendido {
                textoSecundario += " (Completada)"
            }
            
        
            configuracion.secondaryText = textoSecundario
            configuracion.secondaryTextProperties.font = UIFont.systemFont(ofSize: 13)
                        configuracion.secondaryTextProperties.numberOfLines = 0
            
      
            if cita.atendido {
                configuracion.secondaryTextProperties.color = UIColor.systemGreen
            } else {
                configuracion.secondaryTextProperties.color = UIColor.darkGray
            }
            

            celda.contentConfiguration = configuracion
            celda.backgroundColor = UIColor.secondarySystemGroupedBackground
            
            return celda
        }
    
    // MARK: - Acciones al deslizar la celda
        func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
            
            let citaSeleccionada = listaCitas[indexPath.row]
            
            // Determinamos el nuevo estado opuesto al actual
            let nuevoEstado = !citaSeleccionada.atendido
            let tituloBoton = citaSeleccionada.atendido ? "Pendiente" : "Completar"
            let colorBoton = citaSeleccionada.atendido ? UIColor.systemOrange : UIColor.systemGreen
            let iconoBoton = citaSeleccionada.atendido ? "arrow.uturn.backward.circle.fill" : "checkmark.circle.fill"
            
            let accionCambiarEstado = UIContextualAction(style: .normal, title: tituloBoton) { (action, view, completionHandler) in
                
                let db = Firestore.firestore()
                db.collection("citas").document(citaSeleccionada.idDocumento).updateData([
                    "atendido": nuevoEstado
                ]) { error in
                    
                    if let error = error {
                        print("Error al actualizar la cita: \(error.localizedDescription)")
                        Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "No se pudo actualizar el estado.")
                        completionHandler(false)
                    } else {
                        print("¡Estado de la cita actualizado en Firebase!")
                        self.leerCitas()
                        completionHandler(true)
                    }
                }
            }
            
            accionCambiarEstado.backgroundColor = colorBoton
            accionCambiarEstado.image = UIImage(systemName: iconoBoton)
            
            return UISwipeActionsConfiguration(actions: [accionCambiarEstado])
        }
}
