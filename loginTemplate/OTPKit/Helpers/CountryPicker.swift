//
//  CountryPicker.swift
//  MobileOTPLogin
//
//  Created by Balaji Venkatesh on 26/08/25.
//

import SwiftUI

struct CountryCodePicker: View {
    @Binding var selection: Country?
    @State private var countries: [Country] = []
    @Environment(\.locale) var locale
    var body: some View {
        Picker("", selection: $selection) {
            ForEach(countries) { country in
                if let dialCode = country.dialCode {
                    Text("\(dialCode) (\(country.code))")
                        .tag(country)
                }
            }
        }
        .pickerStyle(.menu)
        .labelsHidden()
        .onAppear(perform: getLocales)
        .tint(.primary)
    }
    
    /// Converting JSON into Array
    fileprivate func getLocales() {
        guard let path = Bundle.main.path(forResource: "CountryCodes", ofType: "json"), countries.isEmpty else {
            return
        }
        
        let url = URL(filePath: path)
        guard let jsonData = try? Data(contentsOf: url) else { return }
        let countries = try? JSONDecoder().decode([Country].self, from: jsonData)
            .compactMap({ $0.dialCode != nil ? $0 : nil })
        
        self.countries = countries ?? []
        
        /// I'm fixing the country code to start from +1 (US)
        /// But you can update this to your locale based!
        //let localeIdentifier = locale.region?.identifier
        
        if let selectedCountry = self.countries.first(where: { $0.code == "US" }) {
            selection = selectedCountry
        }
    }
    
    struct Country: Identifiable, Codable, Hashable {
        var id: String = UUID().uuidString
        var name: String
        var dialCode: String?
        var code: String
        
        enum CodingKeys: CodingKey {
            case name
            case dialCode
            case code
        }
    }
}
