//
//  CountryModel.swift
//  CountryCapitalTV
//
//  Created by Vinay Goud Mothkula on 2/23/26.
//

struct APIResponse : Decodable{
    var capital: String?
    var code: String?
    var currency: CurrencyData?
    var flag: String?
    var language: LanguageData?
    var name: String?
    var region: String?
}

struct CurrencyData : Decodable{
    var code: String?
    var name: String?
    var symbol: String?
}

struct LanguageData: Decodable{
    var code: String?
    var name: String?
}

