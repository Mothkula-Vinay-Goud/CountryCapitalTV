//
//  CountryTableViewCell.swift
//  CountryCapitalTV
//
//  Created by Vinay Goud Mothkula on 2/23/26.
//

import UIKit

class CountryTableViewCell: UITableViewCell {
    
    var countrylabel : UILabel?
    var currencyName : UILabel?
    var countryImage: UIImageView?
    
    

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setUpUI()
        setUpSubViewCostraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func setUpUI(){
        countrylabel = UILabel()
        countrylabel?.translatesAutoresizingMaskIntoConstraints = false
        currencyName = UILabel()
        currencyName?.translatesAutoresizingMaskIntoConstraints = false
        countryImage = UIImageView()
        countryImage?.translatesAutoresizingMaskIntoConstraints = false
        
    }
    
    func setUpSubViewCostraints(){
        guard let countrylabel , let currencyName, let countryImage else {return}
        contentView.addSubview(countryImage)
        contentView.addSubview(countrylabel)
        contentView.addSubview(currencyName)
        NSLayoutConstraint.activate([
            countryImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            countryImage.topAnchor.constraint(equalTo: contentView.topAnchor),
            countryImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            countrylabel.leadingAnchor.constraint(equalTo: countryImage.trailingAnchor, constant: 10),
            countrylabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            countrylabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            
            currencyName.leadingAnchor.constraint(equalTo: countrylabel.trailingAnchor, constant: 10),
            currencyName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            currencyName.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10)
            ])
    }
    func configure(selectedCountry: APIResponse){
        countrylabel?.text = selectedCountry.name
        currencyName?.text = selectedCountry.currency?.name
        countryImage?.image = UIImage(named: selectedCountry.flag ?? "")
    }

}
