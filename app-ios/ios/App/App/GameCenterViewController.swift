import UIKit
import WebKit
import GameKit
import Capacitor

/// Ponte entre o jogo (HTML) e o Game Center.
/// O jogo chama window.webkit.messageHandlers.gameCenter.postMessage(...)
///   { tipo: "placar", placar: "godofredo.pontos", valor: 123 }  -> envia pontuação
///   { tipo: "mostrar" }                                          -> abre os placares
class GameCenterViewController: CAPBridgeViewController, WKScriptMessageHandler, GKGameCenterControllerDelegate {
    private var autenticado = false
    private var pendentes: [(String, Int)] = []

    override func capacitorDidLoad() {
        webView?.configuration.userContentController.add(self, name: "gameCenter")
        autenticar()
    }

    private func autenticar() {
        GKLocalPlayer.local.authenticateHandler = { [weak self] tela, erro in
            guard let self = self else { return }
            if let tela = tela {
                self.present(tela, animated: true)
                return
            }
            self.autenticado = GKLocalPlayer.local.isAuthenticated
            if self.autenticado {
                let fila = self.pendentes
                self.pendentes.removeAll()
                for (placar, valor) in fila { self.enviar(placar: placar, valor: valor) }
            }
        }
    }

    private func enviar(placar: String, valor: Int) {
        guard autenticado else {
            pendentes.removeAll { $0.0 == placar }
            pendentes.append((placar, valor))
            return
        }
        GKLeaderboard.submitScore(valor, context: 0, player: GKLocalPlayer.local,
                                  leaderboardIDs: [placar]) { _ in }
    }

    private func mostrar(placar: String?) {
        guard autenticado else { autenticar(); return }
        let vc: GKGameCenterViewController
        if let placar = placar {
            vc = GKGameCenterViewController(leaderboardID: placar, playerScope: .global, timeScope: .allTime)
        } else {
            vc = GKGameCenterViewController(state: .leaderboards)
        }
        vc.gameCenterDelegate = self
        present(vc, animated: true)
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let msg = message.body as? [String: Any], let tipo = msg["tipo"] as? String else { return }
        DispatchQueue.main.async {
            switch tipo {
            case "placar":
                guard let placar = msg["placar"] as? String else { return }
                let valor = (msg["valor"] as? NSNumber)?.intValue ?? 0
                if valor > 0 { self.enviar(placar: placar, valor: valor) }
            case "mostrar":
                self.mostrar(placar: (msg["placar"] as? String) ?? "godofredo.pontos")
            default:
                break
            }
        }
    }

    func gameCenterViewControllerDidFinish(_ gameCenterViewController: GKGameCenterViewController) {
        gameCenterViewController.dismiss(animated: true)
    }
}
