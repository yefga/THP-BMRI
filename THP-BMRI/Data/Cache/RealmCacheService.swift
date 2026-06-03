//
//  RealmCacheService.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation
import RealmSwift

/// Realm implementation of `CacheService`. Each call opens its own Realm so the
/// service is safe to use from the main thread without holding live objects.
/// Failures are swallowed (logged) — a missing cache is never fatal, the app
/// just falls back to the network.
final class RealmCacheService: CacheService {

    private func openRealm() -> Realm? {
        do {
            return try Realm()
        } catch {
            Log.data.error("Realm open failed: \(error.localizedDescription)")
            return nil
        }
    }

    func saveSources(_ sources: [NewsSource], category: String) {
        guard let realm = openRealm() else { return }
        do {
            try realm.write {
                let stale = realm.objects(CachedSource.self).filter("category == %@", category)
                realm.delete(stale)
                realm.add(sources.map(CachedSource.init(source:)), update: .modified)
            }
        } catch {
            Log.data.error("Caching sources failed: \(error.localizedDescription)")
        }
    }

    func loadSources(category: String) -> [NewsSource] {
        guard let realm = openRealm() else { return [] }
        return realm.objects(CachedSource.self)
            .filter("category == %@", category)
            .map { $0.toDomain() }
    }

    func saveArticles(_ articles: [Article], sourceId: String) {
        guard let realm = openRealm() else { return }
        do {
            try realm.write {
                let stale = realm.objects(CachedArticle.self).filter("sourceId == %@", sourceId)
                realm.delete(stale)
                let rows = articles.enumerated().map { index, article in
                    CachedArticle(article: article, sourceId: sourceId, orderIndex: index)
                }
                realm.add(rows, update: .modified)
            }
        } catch {
            Log.data.error("Caching articles failed: \(error.localizedDescription)")
        }
    }

    func loadArticles(sourceId: String) -> [Article] {
        guard let realm = openRealm() else { return [] }
        return realm.objects(CachedArticle.self)
            .filter("sourceId == %@", sourceId)
            .sorted(byKeyPath: "orderIndex")
            .map { $0.toDomain() }
    }
}
