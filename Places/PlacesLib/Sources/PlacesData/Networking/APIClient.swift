//
//  APIClient.swift
//  PlacesLib
//
//  Created by Jeroen Rikhof on 13/01/2026.
//

import CryptoKit
import Foundation

public final class APIClient: NSObject {
    // SHA256 hashes of your server's certificate public keys
    private let pinnedPublicKeyHashes: Set<String> = [
        "pI/WKZ3q3K5qOnIoKmxrrN259IQRVMPcVQguffX+45k=",
        "o1VA/hbjCqQ+VTHU5GzXs/+HSBzygfMpUlvfubn6jrc="
    ]
    
    private let session: URLSession
    
    public init(session: URLSession = URLSession.shared) {
        self.session = session
        super.init()
    }
    
    public func fetch<T: Decodable>(from url: URL) async throws -> T {
        let (data, response) = try await session.data(from: url, delegate: self)
        
        try Task.checkCancellation()
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}

// MARK: - URLSessionDelegate
extension APIClient: URLSessionTaskDelegate {
    
    public func urlSession(_ session: URLSession, task: URLSessionTask, didReceive challenge: URLAuthenticationChallenge, completionHandler: @escaping @Sendable (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        guard challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust,
              let serverTrust = challenge.protectionSpace.serverTrust else {
            completionHandler(.cancelAuthenticationChallenge, nil)
            return
        }
        
        // Validate the certificate chain
        if validatePinnedCertificate(serverTrust: serverTrust) {
            completionHandler(.useCredential, URLCredential(trust: serverTrust))
        } else {
            completionHandler(.cancelAuthenticationChallenge, nil)
        }
    }
    
    private func validatePinnedCertificate(serverTrust: SecTrust) -> Bool {
        guard let certificateChain = SecTrustCopyCertificateChain(serverTrust) as? [SecCertificate] else {
            return false
        }
        
        for certificate in certificateChain {
            guard let publicKey = SecCertificateCopyKey(certificate),
                  let publicKeyData = SecKeyCopyExternalRepresentation(publicKey, nil) as? Data else {
                continue
            }
            
            let hash = SHA256.hash(data: publicKeyData)
            let hashString = Data(hash).base64EncodedString()
            
            if pinnedPublicKeyHashes.contains(hashString) {
                return true
            }
        }
        
        return false
    }
}
