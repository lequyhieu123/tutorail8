//
//  Movie.swift
//  tutorail8
//
//  Created by Trà My Dương on 4/5/2026.
//


//
//  Movie.swift
//  tutorail8
//

import FirebaseFirestore

public struct Movie: Codable {
    @DocumentID var documentID: String?
    var title: String
    var year: Int32
    var duration: Float
}
