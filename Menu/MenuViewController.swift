import UIKit

class MenuViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

} // <-- CIERRE DE LA CLASE PRINCIPAL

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
}
