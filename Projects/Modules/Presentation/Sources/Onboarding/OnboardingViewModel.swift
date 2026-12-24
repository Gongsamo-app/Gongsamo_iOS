import Combine
import Foundation

public final class OnboardingViewModel {

    public enum Phase {
        case initial
        case noticeVisible
        case buttonVisible
    }

    @Published public private(set) var phase: Phase = .initial

    private var cancellables = Set<AnyCancellable>()

    public init() {}

    public func start() {
        let showNotice = Just(Phase.noticeVisible)
            .delay(for: .seconds(2), scheduler: DispatchQueue.main)
        let showButton = Just(Phase.buttonVisible)
            .delay(for: .seconds(2.6), scheduler: DispatchQueue.main)

        showNotice
            .merge(with: showButton)
            .sink { [weak self] phase in
                self?.phase = phase
            }
            .store(in: &cancellables)
    }
}
