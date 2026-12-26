import Foundation
import Security

enum Provider: String, Codable, CaseIterable {
    case openAI, anthropic, gemini, customOpenAI
}

struct APIKeyEntry: Codable, Identifiable {
    let id: UUID
    var name: String
    var provider: Provider
    var model: String
    var baseURL: String? // custom only
    var enabled: Bool
    var selected: Bool
}

final class APIKeyStore {
    private let service = "com.vtlai.apikeys"
    private var entries: [APIKeyEntry] = []
    private let defaults = UserDefaults.standard

    func load() {
        if let data = defaults.data(forKey: "vtlai.entries"),
           let decoded = try? JSONDecoder().decode([APIKeyEntry].self, from: data) {
            entries = decoded
        }
    }

    func save() {
        if let data = try? JSONEncoder().encode(entries) {
            defaults.set(data, forKey: "vtlai.entries")
        }
    }

    func add(_ entry: APIKeyEntry, key: String) {
        entries.append(entry)
        setKey(key, for: entry.id)
        save()
    }

    func update(_ entry: APIKeyEntry, newKey: String?) {
        if let i = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[i] = entry
            if let k = newKey { setKey(k, for: entry.id) }
            save()
        }
    }

    func delete(_ id: UUID) {
        entries.removeAll { $0.id == id }
        deleteKey(for: id)
        save()
    }

    func select(_ id: UUID?) {
        for i in entries.indices { entries[i].selected = (entries[i].id == id) }
        save()
    }

    func disable(_ id: UUID) {
        if let i = entries.firstIndex(where: { $0.id == id }) { entries[i].enabled = false; save() }
    }

    func key(for id: UUID) -> String? {
        let q: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: id.uuidString,
            kSecReturnData as String: true
        ]
        var res: AnyObject?
        guard SecItemCopyMatching(q as CFDictionary, &res) == errSecSuccess,
              let data = res as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private func setKey(_ key: String, for id: UUID) {
        deleteKey(for: id)
        let data = Data(key.utf8)
        let q: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: id.uuidString,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock
        ]
        SecItemAdd(q as CFDictionary, nil)
    }

    private func deleteKey(for id: UUID) {
        let q: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: id.uuidString
        ]
        SecItemDelete(q as CFDictionary)
    }

    func maskedKey(for id: UUID) -> String {
        guard let k = key(for: id), k.count > 4 else { return "****" }
        return String(k.prefix(3)) + "****"
    }
}
