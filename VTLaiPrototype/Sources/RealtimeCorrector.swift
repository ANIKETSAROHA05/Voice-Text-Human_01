import Foundation

final class RealtimeCorrector {
    var pauseDelay: TimeInterval = 0.6
    private var debounceWork: DispatchWorkItem?
    private var lastText: String = ""
    private var lastVersion: Int = 0

    func schedule(text: String, version: Int, send: @escaping (String, Int) -> Void) {
        if text == lastText { return } // unchanged sentence
        debounceWork?.cancel()
        let work = DispatchWorkItem { [weak self] in
            guard let self = self else { return }
            self.lastText = text
            self.lastVersion = version
            send(text, version)
        }
        debounceWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + pauseDelay, execute: work)
    }

    func cancel() { debounceWork?.cancel() }

    func isStale(version: Int) -> Bool { version != lastVersion }
}
