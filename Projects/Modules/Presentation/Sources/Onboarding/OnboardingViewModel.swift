import Combine
import Foundation

public final class OnboardingViewModel {

    public enum Phase {
        case initial
        case noticeVisible
        case buttonVisible
    }

    @Published public private(set) var phase: Phase = .initial

    private static let noticeDelay: TimeInterval = 1
    private static let buttonDelay: TimeInterval = 2.5

    private var cancellables = Set<AnyCancellable>()

    public init() {}

    public func start() {
        let showNotice = Just(Phase.noticeVisible)
            .delay(for: .seconds(Self.noticeDelay), scheduler: DispatchQueue.main)
        let showButton = Just(Phase.buttonVisible)
            .delay(for: .seconds(Self.buttonDelay), scheduler: DispatchQueue.main)

        showNotice
            .merge(with: showButton)
            .sink { [weak self] phase in
                self?.phase = phase
            }
            .store(in: &cancellables)
    }
}
