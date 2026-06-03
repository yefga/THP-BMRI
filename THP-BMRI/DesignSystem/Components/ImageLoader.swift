//
//  ImageLoader.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Tiny async image loader with an in-memory cache — enough for article
/// thumbnails without pulling in a whole image library. Each image view tracks
/// the URL it's loading so recycled cells don't show the wrong picture.
final class ImageLoader {

    static let shared = ImageLoader()
    private let cache = NSCache<NSURL, UIImage>()
    private let session = URLSession(configuration: .default)

    func load(_ url: URL, completion: @escaping (UIImage?) -> Void) {
        if let cached = cache.object(forKey: url as NSURL) {
            completion(cached)
            return
        }
        session.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data, let image = UIImage(data: data) else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            self?.cache.setObject(image, forKey: url as NSURL)
            DispatchQueue.main.async { completion(image) }
        }.resume()
    }
}

private var loadingURLKey: UInt8 = 0

extension UIImageView {

    private var loadingURL: String? {
        get { objc_getAssociatedObject(self, &loadingURLKey) as? String }
        set { objc_setAssociatedObject(self, &loadingURLKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }

    func setImage(urlString: String?, placeholder: UIImage? = nil) {
        image = placeholder
        loadingURL = urlString
        guard let urlString = urlString, let url = URL(string: urlString) else { return }

        ImageLoader.shared.load(url) { [weak self] loaded in
            // Guard against cell reuse: only apply if the URL still matches.
            guard let self = self, self.loadingURL == urlString else { return }
            if let loaded = loaded { self.image = loaded }
        }
    }
}
