import UIKit

class DiccionarioTableViewCell: UITableViewCell {

    // 1. El contenedor de la fotografía
    @IBOutlet weak var imgAnimal: UIImageView!
    
    // 2. Tus 5 Labels optimizados
    @IBOutlet weak var lblRaza: UILabel!
    @IBOutlet weak var lblEsperanzaVida: UILabel!
    @IBOutlet weak var lblPesoAltura: UILabel!
    @IBOutlet weak var lblOrigen: UILabel!
    @IBOutlet weak var lblTemperamento: UILabel!

    // Esta función se ejecuta una sola vez cuando la celda se crea
    override func awakeFromNib() {
            super.awakeFromNib()
            
            // Estilos visuales de la celda
            imgAnimal.layer.cornerRadius = 8
            imgAnimal.clipsToBounds = true
            
            lblRaza.font = UIFont.boldSystemFont(ofSize: 18)
            lblRaza.textColor = UIColor.systemIndigo
            
            let labelsSecundarios = [lblEsperanzaVida, lblPesoAltura, lblOrigen, lblTemperamento]
            for lbl in labelsSecundarios {
                lbl?.font = UIFont.systemFont(ofSize: 13)
                lbl?.textColor = UIColor.darkGray
            }
        }

        override func setSelected(_ selected: Bool, animated: Bool) {
            super.setSelected(selected, animated: animated)
        }
    }
