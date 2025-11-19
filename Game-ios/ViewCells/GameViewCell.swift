//
//  GameViewCell.swift
//  Game-ios
//
//  Created by Mananas on 13/11/25.
//

import UIKit


class GameViewCell: UITableViewCell {
    
    @IBOutlet weak var cardView: UIView!
    
    @IBOutlet weak var ThumbnailImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var genreLabel: UILabel!
    
    @IBOutlet weak var platformLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        cardView.layer.cornerRadius = 16
        cardView.layer.masksToBounds = true
   
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    func render(game: Game) {
        titleLabel.text = game.title
        platformLabel.text = game.platform
        genreLabel.text = game.genre
        ThumbnailImageView.loadFrom(url: game.thumbnail)
    }
    
}
