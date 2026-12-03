import Foundation
import Security
import CryptoKit
var refs: CFTypeRef?
guard SecItemCopyMatching([kSecClass:kSecClassIdentity,kSecReturnRef:true,kSecMatchLimit:kSecMatchLimitAll] as CFDictionary,&refs) == errSecSuccess else {fatalError("No signing identities")}
let identity = (refs as! [SecIdentity]).first {
  var cert: SecCertificate?
  guard SecIdentityCopyCertificate($0,&cert) == errSecSuccess, let cert else {return false}
  return SHA256.hash(data:SecCertificateCopyData(cert) as Data).map { String(format:"%02x",$0) }.joined() == "31fd9d70d8bd6289483b15a2e5b7e36b59ffd05bdc19079b7c91ed1fa7cff2bc"
}
guard let identity else { fatalError("Missing Wink Developer ID signing identity") }
let files = try Dictionary(uniqueKeysWithValues:["manifest.json","index.html","style.css","app.js"].map { ($0,try Data(contentsOf:URL(fileURLWithPath:$0))) })
let data = try JSONEncoder().encode(files)
var encoder: CMSEncoder?, output: CFData?
guard CMSEncoderCreate(&encoder) == noErr, let encoder,
      CMSEncoderSetSignerAlgorithm(encoder,kCMSEncoderDigestAlgorithmSHA256) == noErr,
      CMSEncoderAddSigners(encoder,identity) == noErr,
      data.withUnsafeBytes({CMSEncoderUpdateContent(encoder,$0.baseAddress!,$0.count)}) == noErr,
      CMSEncoderCopyEncodedContent(encoder,&output) == noErr, let output else {fatalError("Signing failed")}
try (output as Data).write(to:URL(fileURLWithPath:"spotify.cms"),options:.atomic)
