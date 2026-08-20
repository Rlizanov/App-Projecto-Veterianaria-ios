import UIKit
import FirebaseAuth
import FirebaseFirestore

class MenuViewController: UIViewController {
    
    // 1. Conecta tu label desde el Storyboard hacia aquí
    @IBOutlet weak var lblNombreDoctor: UILabel!
    
    // Instanciamos la base de datos
    let db = Firestore.firestore()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 2. Llamamos a la función en cuanto la pantalla cargue
        cargarNombreDelDoctor()
    }
}// <-- CIERRE DE LA CLASE PRINCIPAL

// LA EXTENSIÓN DEBE DECIR "MenuViewController"
extension MenuViewController: UICollectionViewDataSource, UICollectionViewDelegate {
        
    // 1. ¿Cuántos botones tendrá tu menú?
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 6
    }
        
    // 2. ¿Qué va a mostrar cada botón?
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            
        // Aquí usamos el identificador "MenuCell" del Storyboard
        let celda = collectionView.dequeueReusableCell(withReuseIdentifier: "MenuCell", for: indexPath) as! MenuCollectionViewCell
            
        // Configuramos el contenido dependiendo del número de celda
        if indexPath.row == 0 {
            celda.tituloLabel.text = "Registrar Mascota"
            celda.iconoImageView.image = UIImage(named: "pacientes")
        } else if indexPath.row == 1 {
            celda.tituloLabel.text = "Registrar citas"
            celda.iconoImageView.image = UIImage(named: "agregar-archivo")
        } else if indexPath.row == 2{
            celda.tituloLabel.text = "Mis citas"
            celda.iconoImageView.image = UIImage(named: "calendario")
        } else if indexPath.row == 3{
            celda.tituloLabel.text = "Buscar Mascota"
            celda.iconoImageView.image = UIImage(named: "buscar")
        } else if indexPath.row == 4{
            celda.tituloLabel.text = "Diccionario"
            celda.iconoImageView.image = UIImage(named: "libro")
        }else {
            celda.tituloLabel.text = "Mi Perfil"
            celda.iconoImageView.image = UIImage(named: "usuario")
        }
        
            
        return celda
    }
    
    // 3. Función para detectar y controlar los clics
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        // indexPath.row nos dice qué número de celda tocó el usuario (0, 1, 2 o 3)
        if indexPath.row == 0 {
            print("Registrar Macota")
            performSegue(withIdentifier: "irRegistrarMascota", sender: self)
        } else if indexPath.row == 1 {
            print("Registrar Cita")
            performSegue(withIdentifier: "irRegistrarCita", sender: self)
        } else if indexPath.row == 2 {
            print("Mis citas")
            performSegue(withIdentifier: "irListaCitas", sender: self)
        } else if indexPath.row == 3 {
            print("Buscar Mascota")
            performSegue(withIdentifier: "irListadoMacotas", sender: self)
        } else if indexPath.row == 4 {
            print("Diccionario")
            performSegue(withIdentifier: "irDiccionario", sender: self)
        } else {
            performSegue(withIdentifier: "irAMiPerfil", sender: self)
        }
    }
    
    func cargarNombreDelDoctor() {
            // 1. Obtenemos el ID exacto del usuario que tiene la sesión abierta
            guard let idUsuarioLogueado = Auth.auth().currentUser?.uid else {
                print("No hay ningún usuario logueado")
                return
            }
            
            // 2. Buscamos el documento de este usuario en la colección "usuarios"
            db.collection("usuarios").document(idUsuarioLogueado).getDocument { (documento, error) in
                
                if let error = error {
                    print("Error al descargar los datos del doctor: \(error.localizedDescription)")
                    return
                }
                
                // 3. Verificamos que el documento exista y extraemos la información
                if let documento = documento, documento.exists {
                    
                    let datos = documento.data()
                    // Usamos "nombres" porque así se llama el campo en tu base de datos
                    let nombreCompleto = datos?["nombres"] as? String ?? "Doctor"
                    
                    // 4. Imprimimos el nombre en la pantalla (siempre en el hilo principal)
                    DispatchQueue.main.async {
                        self.lblNombreDoctor.text = nombreCompleto
                    }
                    
                } else {
                    print("El usuario existe en Auth pero no tiene datos en la colección 'usuarios'")
                }
            }
        }
}


// MARK: - Diseño dinámico de las celdas (Espaciado homogéneo)
extension MenuViewController: UICollectionViewDelegateFlowLayout {

    // 1. Calculamos el tamaño exacto de cada botón según la pantalla
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let columnas: CGFloat = 2
        let espacioEntreCeldas: CGFloat = 15 // Separación en el medio
        
        // Sumamos los márgenes laterales (ej. 20 a la izquierda + 20 a la derecha = 40)
        let margenesLaterales: CGFloat = 40
        
        // Restamos los espacios vacíos al ancho total de la pantalla
        let anchoDisponible = collectionView.frame.width - margenesLaterales - espacioEntreCeldas
        
        // Dividimos el espacio sobrante entre 2
        let anchoCelda = anchoDisponible / columnas
        
        // Le damos más altura que anchura para que quepa bien el ícono y el texto de dos líneas
        return CGSize(width: anchoCelda, height: anchoCelda + 30)
    }
    
    // 2. Definimos el espacio vertical entre las filas (hacia abajo)
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 30
    }
}
