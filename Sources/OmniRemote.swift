import SwiftUI

// MARK: - Models & Enums

enum TransportChannel: String, Codable, CaseIterable, Identifiable {
    case irDongle = "IR-адаптер"
    case tcpSocket = "Wi-Fi / TCP"
    case udpSocket = "Wi-Fi / UDP"
    case httpWebhook = "HTTP / Webhook"
    case bleBridge = "Bluetooth LE"
    case mqttBus = "MQTT Bus"
    case zigbeeHub = "Zigbee Hub"
    case serialBridge = "Serial / USB"
    case customBus = "Custom Bus"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .irDongle: return "sensor.tag.radiowaves.forward"
        case .tcpSocket: return "network"
        case .udpSocket: return "dot.radiowaves.left.and.right"
        case .httpWebhook: return "globe"
        case .bleBridge: return "antenna.radiowaves.left.and.right"
        case .mqttBus: return "arrow.triangle.branch"
        case .zigbeeHub: return "house.fill"
        case .serialBridge: return "cable.connector"
        case .customBus: return "cpu"
        }
    }

    var defaultPort: Int {
        switch self {
        case .irDongle: return 8080
        case .tcpSocket: return 9000
        case .udpSocket: return 5555
        case .httpWebhook: return 80
        case .bleBridge: return 443
        case .mqttBus: return 1883
        case .zigbeeHub: return 8081
        case .serialBridge: return 115200
        case .customBus: return 7777
        }
    }

    var descriptionText: String {
        switch self {
        case .irDongle: return "Инфракрасные коды для ТВ, кондиционеров и аудиотехники"
        case .tcpSocket: return "Надёжное потоковое соединение по TCP"
        case .udpSocket: return "Быстрая отправка дейтаграмм по UDP"
        case .httpWebhook: return "REST / Webhook запросы на контроллер или шлюз"
        case .bleBridge: return "Мост управления по Bluetooth Low Energy"
        case .mqttBus: return "Публикация команд в топики брокера MQTT"
        case .zigbeeHub: return "Локальные команды сценариев умного дома"
        case .serialBridge: return "Последовательный интерфейс или UART-шлюз"
        case .customBus: return "Пользовательский протокол обмена пакетами"
        }
    }
}

enum CodeFormat: String, Codable, CaseIterable, Identifiable {
    case hex = "HEX"
    case base64 = "Base64"
    case rawTimings = "RAW / Pulses"
    case asciiText = "TEXT / ASCII"
    case jsonPayload = "JSON"
    case necIr = "NEC IR"
    case customExt = "CUSTOM"

    var id: String { rawValue }

    var samplePrefix: String {
        switch self {
        case .hex: return "0x"
        case .base64: return "SGVsbG8="
        case .rawTimings: return "+9000 -4500 +560"
        case .asciiText: return "CMD_"
        case .jsonPayload: return "{\"action\":\"\"}"
        case .necIr: return "NEC:0x20DF"
        case .customExt: return "EXT:"
        }
    }
}

enum LogSeverity: String, Codable, CaseIterable, Identifiable {
    case info = "INFO"
    case success = "OK"
    case warning = "WARN"
    case error = "ERR"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .info: return "info.circle"
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error: return "xmark.octagon.fill"
        }
    }
}

enum DeviceCategory: String, Codable, CaseIterable, Identifiable {
    case tv = "Телевизор"
    case audio = "Аудио / AV"
    case climate = "Климат"
    case lighting = "Освещение"
    case media = "Медиаплеер"
    case lab = "Стенд / IoT"

    var id: String { rawValue }
}

struct RemoteCommand: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var payload: String
    var format: CodeFormat
    var note: String
    var repeatCount: Int = 1
    var isFavorite: Bool = false
}

struct MacroStep: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var commandTitle: String
    var payload: String
    var format: CodeFormat
    var delayMs: Int
}

struct RemoteMacro: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var name: String
    var summary: String
    var steps: [MacroStep]
}

struct LogEntry: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var timestamp: String
    var severity: LogSeverity
    var profileName: String
    var message: String
}

struct ConnectionProfile: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var name: String
    var room: String
    var category: DeviceCategory
    var channel: TransportChannel
    var host: String
    var port: Int
    var pathOrTopic: String
    var commands: [RemoteCommand]
    var isConnected: Bool = false
    var signalStrength: Int = 88
}

// MARK: - Preset Catalog

enum PresetLibrary {
    static func makeCommandsSet1() -> [RemoteCommand] {
        [
            RemoteCommand(title: "Питание", payload: "0x20DF10EF", format: .hex, note: "Вкл / Выкл питания", isFavorite: true),
            RemoteCommand(title: "Громкость +", payload: "0x20DF40BF", format: .hex, note: "Увеличить громкость", isFavorite: true),
            RemoteCommand(title: "Громкость -", payload: "0x20DFC03F", format: .hex, note: "Уменьшить громкость", isFavorite: true),
            RemoteCommand(title: "Без звука", payload: "0x20DF906F", format: .hex, note: "Mute"),
            RemoteCommand(title: "Канал +", payload: "0x20DF00FF", format: .hex, note: "Следующий канал"),
            RemoteCommand(title: "Канал -", payload: "0x20DF807F", format: .hex, note: "Предыдущий канал"),
            RemoteCommand(title: "Источник HDMI 1", payload: "0x20DF738C", format: .hex, note: "Вход HDMI 1"),
            RemoteCommand(title: "Источник HDMI 2", payload: "0x20DF33CC", format: .hex, note: "Вход HDMI 2"),
            RemoteCommand(title: "Источник HDMI 3", payload: "0x20DFB34C", format: .hex, note: "Вход HDMI 3"),
            RemoteCommand(title: "Меню", payload: "0x20DFC23D", format: .hex, note: "Системное меню"),
            RemoteCommand(title: "Домой", payload: "0x20DF3EC1", format: .hex, note: "Главный экран"),
            RemoteCommand(title: "Назад", payload: "0x20DF14EB", format: .hex, note: "Шаг назад"),
            RemoteCommand(title: "Вверх", payload: "0x20DF02FD", format: .hex, note: "Навигация вверх"),
            RemoteCommand(title: "Вниз", payload: "0x20DF827D", format: .hex, note: "Навигация вниз"),
            RemoteCommand(title: "Влево", payload: "0x20DFE01F", format: .hex, note: "Навигация влево"),
            RemoteCommand(title: "Вправо", payload: "0x20DF609F", format: .hex, note: "Навигация вправо"),
            RemoteCommand(title: "OK / Выбор", payload: "0x20DF22DD", format: .hex, note: "Подтвердить выбор"),
            RemoteCommand(title: "Информация", payload: "0x20DFF807", format: .hex, note: "Экранная информация")
        ]
    }

    static func makeCommandsSet2() -> [RemoteCommand] {
        [
            RemoteCommand(title: "Play / Pause", payload: "{\"cmd\":\"playback.toggle\"}", format: .jsonPayload, note: "Пауза / воспроизведение", isFavorite: true),
            RemoteCommand(title: "Следующий трек", payload: "{\"cmd\":\"playback.next\"}", format: .jsonPayload, note: "Next media item", isFavorite: true),
            RemoteCommand(title: "Предыдущий трек", payload: "{\"cmd\":\"playback.prev\"}", format: .jsonPayload, note: "Previous media item"),
            RemoteCommand(title: "Стоп", payload: "{\"cmd\":\"playback.stop\"}", format: .jsonPayload, note: "Остановить"),
            RemoteCommand(title: "Громкость 25%", payload: "{\"cmd\":\"volume.set\",\"value\":25}", format: .jsonPayload, note: "Уровень 25%"),
            RemoteCommand(title: "Громкость 50%", payload: "{\"cmd\":\"volume.set\",\"value\":50}", format: .jsonPayload, note: "Уровень 50%"),
            RemoteCommand(title: "Громкость 75%", payload: "{\"cmd\":\"volume.set\",\"value\":75}", format: .jsonPayload, note: "Уровень 75%"),
            RemoteCommand(title: "Ночной режим", payload: "{\"cmd\":\"dsp.night\",\"enabled\":true}", format: .jsonPayload, note: "Сжатие динамики"),
            RemoteCommand(title: "Кинотеатр DSP", payload: "{\"cmd\":\"dsp.preset\",\"mode\":\"cinema\"}", format: .jsonPayload, note: "Объёмный звук"),
            RemoteCommand(title: "Музыка DSP", payload: "{\"cmd\":\"dsp.preset\",\"mode\":\"music\"}", format: .jsonPayload, note: "Стерео пресет"),
            RemoteCommand(title: "Статус хаба", payload: "GET_STATUS", format: .asciiText, note: "Запрос состояния"),
            RemoteCommand(title: "Перезапуск службы", payload: "RESTART_SVC", format: .asciiText, note: "Перезапуск демона")
        ]
    }

    static func makeCommandsSet3() -> [RemoteCommand] {
        [
            RemoteCommand(title: "Включить свет", payload: "01 05 00 01 FF 00 DD FA", format: .hex, note: "Реле канала 1 ON", isFavorite: true),
            RemoteCommand(title: "Выключить свет", payload: "01 05 00 01 00 00 9C 0A", format: .hex, note: "Реле канала 1 OFF", isFavorite: true),
            RemoteCommand(title: "Яркость 20%", payload: "DIM:20", format: .asciiText, note: "Приглушённый свет"),
            RemoteCommand(title: "Яркость 60%", payload: "DIM:60", format: .asciiText, note: "Рабочий уровень"),
            RemoteCommand(title: "Яркость 100%", payload: "DIM:100", format: .asciiText, note: "Полная яркость"),
            RemoteCommand(title: "Тёплый свет", payload: "CCT:2700K", format: .asciiText, note: "2700K вечер"),
            RemoteCommand(title: "Нейтральный свет", payload: "CCT:4000K", format: .asciiText, note: "4000K нейтральный"),
            RemoteCommand(title: "Холодный свет", payload: "CCT:6000K", format: .asciiText, note: "6000K дневной"),
            RemoteCommand(title: "Пульсация RAW", payload: "+9000 -4500 +560 -560 +560 -1690", format: .rawTimings, note: "Тестовый импульс"),
            RemoteCommand(title: "Ping узла", payload: "PING", format: .asciiText, note: "Проверка ответа")
        ]
    }

    static func makeCommandsSet4() -> [RemoteCommand] {
        [
            RemoteCommand(title: "Кондиционер 21°C", payload: "AC:TEMP=21;MODE=COOL", format: .asciiText, note: "Охлаждение 21°C", isFavorite: true),
            RemoteCommand(title: "Кондиционер 23°C", payload: "AC:TEMP=23;MODE=AUTO", format: .asciiText, note: "Авто 23°C"),
            RemoteCommand(title: "Кондиционер 25°C", payload: "AC:TEMP=25;MODE=ECO", format: .asciiText, note: "Эко 25°C"),
            RemoteCommand(title: "Скорость вентилятора Auto", payload: "AC:FAN=AUTO", format: .asciiText, note: "Автообдув"),
            RemoteCommand(title: "Скорость вентилятора High", payload: "AC:FAN=HIGH", format: .asciiText, note: "Турбо обдув"),
            RemoteCommand(title: "Выключить климат", payload: "AC:POWER=OFF", format: .asciiText, note: "Отключение климата"),
            RemoteCommand(title: "Датчик температуры", payload: "READ:TEMP_C", format: .asciiText, note: "Считать температуру"),
            RemoteCommand(title: "Датчик влажности", payload: "READ:HUM_RH", format: .asciiText, note: "Считать влажность"),
            RemoteCommand(title: "Пакет Base64", payload: "U1RBVFVTX09L", format: .base64, note: "Кодированный пакет"),
            RemoteCommand(title: "Кастомный код", payload: "NEC:0x20DF:0x10EF", format: .necIr, note: "NEC адрес + команда")
        ]
    }

    static func makeProfiles() -> [ConnectionProfile] {
        [
            ConnectionProfile(
                name: "Гостиная TV / IR",
                room: "Гостиная",
                category: .tv,
                channel: .irDongle,
                host: "192.168.1.50",
                port: 8080,
                pathOrTopic: "/ir/tv/send",
                commands: makeCommandsSet1(),
                isConnected: true,
                signalStrength: 94
            ),
            ConnectionProfile(
                name: "Media Hub TCP",
                room: "Гостиная",
                category: .media,
                channel: .tcpSocket,
                host: "192.168.1.60",
                port: 9000,
                pathOrTopic: "media/hub/v1",
                commands: makeCommandsSet2(),
                isConnected: true,
                signalStrength: 91
            ),
            ConnectionProfile(
                name: "UDP Light Controller",
                room: "Комната",
                category: .lighting,
                channel: .udpSocket,
                host: "192.168.1.75",
                port: 5555,
                pathOrTopic: "udp/light/bus",
                commands: makeCommandsSet3(),
                isConnected: false,
                signalStrength: 78
            ),
            ConnectionProfile(
                name: "Climate & Sensor Node",
                room: "Комната",
                category: .climate,
                channel: .mqttBus,
                host: "192.168.1.82",
                port: 1883,
                pathOrTopic: "home/room/climate",
                commands: makeCommandsSet4(),
                isConnected: true,
                signalStrength: 86
            ),
            ConnectionProfile(
                name: "AV Receiver Webhook",
                room: "Студия",
                category: .audio,
                channel: .httpWebhook,
                host: "192.168.1.90",
                port: 8088,
                pathOrTopic: "/webhook/avr",
                commands: makeCommandsSet2(),
                isConnected: false,
                signalStrength: 69
            ),
            ConnectionProfile(
                name: "BLE Remote Bridge",
                room: "Кабинет",
                category: .lab,
                channel: .bleBridge,
                host: "BLE-BRIDGE-01",
                port: 443,
                pathOrTopic: "gatt/ffe1",
                commands: makeCommandsSet3(),
                isConnected: false,
                signalStrength: 83
            ),
            ConnectionProfile(
                name: "Zigbee Scene Gateway",
                room: "Коридор",
                category: .lighting,
                channel: .zigbeeHub,
                host: "192.168.1.105",
                port: 8081,
                pathOrTopic: "zigbee2mqtt/bridge",
                commands: makeCommandsSet3(),
                isConnected: true,
                signalStrength: 95
            ),
            ConnectionProfile(
                name: "UART Bench Console",
                room: "Лаборатория",
                category: .lab,
                channel: .serialBridge,
                host: "192.168.1.120",
                port: 115200,
                pathOrTopic: "/dev/ttyUSB0",
                commands: makeCommandsSet4(),
                isConnected: false,
                signalStrength: 100
            )
        ]
    }

    static func makeMacros() -> [RemoteMacro] {
        [
            RemoteMacro(
                name: "Вечерний просмотр",
                summary: "Включает ТВ, приглушает свет и задаёт комфортную громкость",
                steps: [
                    MacroStep(commandTitle: "Питание ТВ", payload: "0x20DF10EF", format: .hex, delayMs: 300),
                    MacroStep(commandTitle: "Свет 20%", payload: "DIM:20", format: .asciiText, delayMs: 250),
                    MacroStep(commandTitle: "Кинотеатр DSP", payload: "{\"cmd\":\"dsp.preset\",\"mode\":\"cinema\"}", format: .jsonPayload, delayMs: 200)
                ]
            ),
            RemoteMacro(
                name: "Утренний старт",
                summary: "Включает освещение и климат-контроль на 22°C",
                steps: [
                    MacroStep(commandTitle: "Свет 60%", payload: "DIM:60", format: .asciiText, delayMs: 200),
                    MacroStep(commandTitle: "Климат 22°C", payload: "AC:TEMP=22;MODE=AUTO", format: .asciiText, delayMs: 250),
                    MacroStep(commandTitle: "Статус хаба", payload: "GET_STATUS", format: .asciiText, delayMs: 150)
                ]
            ),
            RemoteMacro(
                name: "Диагностика сети",
                summary: "Проверяет отклик узлов и считывает показания датчиков",
                steps: [
                    MacroStep(commandTitle: "Ping узла", payload: "PING", format: .asciiText, delayMs: 150),
                    MacroStep(commandTitle: "Температура", payload: "READ:TEMP_C", format: .asciiText, delayMs: 150),
                    MacroStep(commandTitle: "Влажность", payload: "READ:HUM_RH", format: .asciiText, delayMs: 150)
                ]
            ),
            RemoteMacro(
                name: "Ночной режим",
                summary: "Отключает яркий свет и переводит аудио в тихий режим",
                steps: [
                    MacroStep(commandTitle: "Ночной режим DSP", payload: "{\"cmd\":\"dsp.night\",\"enabled\":true}", format: .jsonPayload, delayMs: 200),
                    MacroStep(commandTitle: "Свет выкл", payload: "DIM:0", format: .asciiText, delayMs: 200)
                ]
            )
        ]
    }
}

// MARK: - App Store

@MainActor
final class OmniRemoteStore: ObservableObject {
    @Published var connections: [ConnectionProfile] = []
    @Published var macros: [RemoteMacro] = []
    @Published var logs: [LogEntry] = []
    @Published var selectedConnectionID: UUID?
    @Published var lastLog: String = "Система инициализирована"
    @Published var autoReconnect: Bool = true
    @Published var hapticFeedbackEnabled: Bool = true
    @Published var showRawPayloads: Bool = true

    init() {
        loadDefaultData()
    }

    var selectedConnection: ConnectionProfile? {
        get {
            guard let id = selectedConnectionID else { return connections.first }
            return connections.first(where: { $0.id == id }) ?? connections.first
        }
        set {
            guard let updated = newValue,
                  let idx = connections.firstIndex(where: { $0.id == updated.id }) else { return }
            connections[idx] = updated
        }
    }

    private func currentTimeString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        return formatter.string(from: Date())
    }

    func appendLog(severity: LogSeverity, profileName: String, message: String) {
        let entry = LogEntry(
            timestamp: currentTimeString(),
            severity: severity,
            profileName: profileName,
            message: message
        )
        logs.insert(entry, at: 0)
        if logs.count > 250 {
            logs.removeLast(logs.count - 250)
        }
        lastLog = "[\(entry.timestamp)] \(profileName): \(message)"
    }

    func clearLogs() {
        logs.removeAll()
        appendLog(severity: .info, profileName: "System", message: "Журнал очищен")
    }

    func loadDefaultData() {
        connections = PresetLibrary.makeProfiles()
        macros = PresetLibrary.makeMacros()
        selectedConnectionID = connections.first?.id
        logs = []
        appendLog(severity: .info, profileName: "OmniRemote", message: "Загружено профилей: \(connections.count), макросов: \(macros.count)")
    }

    func toggleConnection(for id: UUID) {
        guard let idx = connections.firstIndex(where: { $0.id == id }) else { return }
        connections[idx].isConnected.toggle()
        let stateLabel = connections[idx].isConnected ? "Подключено" : "Отключено"
        let severity: LogSeverity = connections[idx].isConnected ? .success : .warning
        appendLog(
            severity: severity,
            profileName: connections[idx].name,
            message: "\(stateLabel) (\(connections[idx].channel.rawValue), \(connections[idx].host):\(connections[idx].port))"
        )
    }

    func pingProfile(_ profile: ConnectionProfile) {
        let latency = Int.random(in: 8...42)
        appendLog(
            severity: .success,
            profileName: profile.name,
            message: "Ответ получен за \(latency) мс по \(profile.channel.rawValue)"
        )
    }

    func sendCommand(_ command: RemoteCommand, via profile: ConnectionProfile) {
        let count = max(1, command.repeatCount)
        appendLog(
            severity: .info,
            profileName: profile.name,
            message: "Отправка «\(command.title)» [\(command.format.rawValue), x\(count)]: \(command.payload)"
        )
    }

    func toggleFavorite(commandID: UUID, in profileID: UUID) {
        guard let pIdx = connections.firstIndex(where: { $0.id == profileID }),
              let cIdx = connections[pIdx].commands.firstIndex(where: { $0.id == commandID }) else { return }
        connections[pIdx].commands[cIdx].isFavorite.toggle()
        let favState = connections[pIdx].commands[cIdx].isFavorite ? "в избранном" : "снято из избранного"
        appendLog(
            severity: .info,
            profileName: connections[pIdx].name,
            message: "Команда «\(connections[pIdx].commands[cIdx].title)» — \(favState)"
        )
    }

    func addCommand(
        to profileID: UUID,
        title: String,
        payload: String,
        format: CodeFormat,
        note: String,
        repeatCount: Int = 1
    ) {
        guard let idx = connections.firstIndex(where: { $0.id == profileID }) else { return }
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanPayload = payload.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty, !cleanPayload.isEmpty else {
            appendLog(severity: .error, profileName: connections[idx].name, message: "Не заполнены название или код команды")
            return
        }

        let newCommand = RemoteCommand(
            title: cleanTitle,
            payload: cleanPayload,
            format: format,
            note: note.trimmingCharacters(in: .whitespacesAndNewlines),
            repeatCount: max(1, repeatCount),
            isFavorite: false
        )
        connections[idx].commands.append(newCommand)
        appendLog(severity: .success, profileName: connections[idx].name, message: "Добавлена команда «\(cleanTitle)»")
    }

    func deleteCommand(commandID: UUID, from profileID: UUID) {
        guard let pIdx = connections.firstIndex(where: { $0.id == profileID }) else { return }
        connections[pIdx].commands.removeAll { $0.id == commandID }
        appendLog(severity: .warning, profileName: connections[pIdx].name, message: "Команда удалена")
    }

    func addConnection(
        name: String,
        room: String,
        category: DeviceCategory,
        channel: TransportChannel,
        host: String,
        port: Int,
        pathOrTopic: String
    ) {
        let cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty else {
            appendLog(severity: .error, profileName: "System", message: "Имя профиля не может быть пустым")
            return
        }

        let profile = ConnectionProfile(
            name: cleanName,
            room: room.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Общая" : room,
            category: category,
            channel: channel,
            host: host.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "192.168.1.100" : host,
            port: port > 0 ? port : channel.defaultPort,
            pathOrTopic: pathOrTopic.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "/" : pathOrTopic,
            commands: [
                RemoteCommand(title: "Тест питания", payload: "0x01", format: .hex, note: "Тестовый пакет", isFavorite: true),
                RemoteCommand(title: "Ping", payload: "PING", format: .asciiText, note: "Проверка связи")
            ],
            isConnected: true,
            signalStrength: 90
        )
        connections.append(profile)
        selectedConnectionID = profile.id
        appendLog(severity: .success, profileName: cleanName, message: "Создан профиль подключения (\(channel.rawValue))")
    }

    func runMacro(_ macro: RemoteMacro) {
        let targetName = selectedConnection?.name ?? "Все каналы"
        appendLog(severity: .info, profileName: targetName, message: "Запуск макроса «\(macro.name)» (\(macro.steps.count) шагов)")
        for step in macro.steps {
            appendLog(
                severity: .success,
                profileName: targetName,
                message: "Шаг «\(step.commandTitle)» [\(step.format.rawValue), +\(step.delayMs) мс]: \(step.payload)"
            )
        }
    }
}

// MARK: - Views

struct RemoteControlView: View {
    @EnvironmentObject private var store: OmniRemoteStore
    @State private var searchText: String = ""
    @State private var onlyFavorites: Bool = false
    @State private var showingAddCommand = false

    @State private var newTitle = ""
    @State private var newPayload = ""
    @State private var newFormat: CodeFormat = .hex
    @State private var newNote = ""
    @State private var newRepeatCount = 1

    private var activeProfile: ConnectionProfile? {
        store.selectedConnection
    }

    private var filteredCommands: [RemoteCommand] {
        guard let commands = activeProfile?.commands else { return [] }
        return commands.filter { cmd in
            let matchesFavorite = !onlyFavorites || cmd.isFavorite
            let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            let matchesQuery = trimmed.isEmpty ||
                cmd.title.localizedCaseInsensitiveContains(trimmed) ||
                cmd.payload.localizedCaseInsensitiveContains(trimmed) ||
                cmd.note.localizedCaseInsensitiveContains(trimmed) ||
                cmd.format.rawValue.localizedCaseInsensitiveContains(trimmed)
            return matchesFavorite && matchesQuery
        }
    }

    var body: some View {
        NavigationStack {
            List {
                if !store.connections.isEmpty {
                    Section("Активный профиль") {
                        Picker("Устройство", selection: $store.selectedConnectionID) {
                            ForEach(store.connections) { item in
                                Text("\(item.name) (\(item.room))").tag(Optional(item.id))
                            }
                        }
                    }
                }

                if let profile = activeProfile {
                    Section("Состояние канала") {
                        HStack(spacing: 12) {
                            Image(systemName: profile.channel.icon)
                                .font(.title2)
                                .foregroundStyle(.tint)

                            VStack(alignment: .leading, spacing: 3) {
                                Text(profile.name)
                                    .font(.headline)
                                Text("\(profile.channel.rawValue) • \(profile.host):\(profile.port)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Text("Путь/топик: \(profile.pathOrTopic) • Сигнал: \(profile.signalStrength)%")
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Button(profile.isConnected ? "Отключить" : "Подключить") {
                                store.toggleConnection(for: profile.id)
                            }
                            .buttonStyle(.borderedProminent)
                        }

                        HStack {
                            Button {
                                store.pingProfile(profile)
                            } label: {
                                Label("Проверить связь", systemImage: "waveform.path.ecg")
                            }
                            .buttonStyle(.bordered)

                            Spacer()

                            Toggle("Только избранное", isOn: $onlyFavorites)
                                .labelsHidden()
                            Text("Избранное")
                                .font(.caption)
                        }

                        Text(store.lastLog)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }

                    Section("Команды управления (\(filteredCommands.count))") {
                        ForEach(filteredCommands) { cmd in
                            HStack(spacing: 10) {
                                Button {
                                    store.sendCommand(cmd, via: profile)
                                } label: {
                                    VStack(alignment: .leading, spacing: 3) {
                                        HStack {
                                            Text(cmd.title)
                                                .font(.body.weight(.medium))
                                                .foregroundStyle(.primary)
                                            if cmd.repeatCount > 1 {
                                                Text("x\(cmd.repeatCount)")
                                                    .font(.caption2.bold())
                                                    .padding(.horizontal, 6)
                                                    .padding(.vertical, 2)
                                                    .background(.secondary.opacity(0.15))
                                                    .clipShape(Capsule())
                                            }
                                        }

                                        if store.showRawPayloads {
                                            Text("\(cmd.format.rawValue): \(cmd.payload)")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }

                                        if !cmd.note.isEmpty {
                                            Text(cmd.note)
                                                .font(.caption2)
                                                .foregroundStyle(.tertiary)
                                        }
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                }
                                .buttonStyle(.plain)

                                Button {
                                    store.toggleFavorite(commandID: cmd.id, in: profile.id)
                                } label: {
                                    Image(systemName: cmd.isFavorite ? "star.fill" : "star")
                                        .foregroundStyle(cmd.isFavorite ? .yellow : .secondary)
                                }
                                .buttonStyle(.plain)

                                Button {
                                    store.sendCommand(cmd, via: profile)
                                } label: {
                                    Image(systemName: "paperplane.fill")
                                        .foregroundStyle(.tint)
                                }
                                .buttonStyle(.plain)
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    store.deleteCommand(commandID: cmd.id, from: profile.id)
                                } label: {
                                    Label("Удалить", systemImage: "trash")
                                }
                            }
                        }

                        Button {
                            showingAddCommand = true
                        } label: {
                            Label("Добавить команду", systemImage: "plus.circle.fill")
                        }
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Поиск команды, формата или кода")
            .navigationTitle("OmniRemote")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddCommand = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddCommand) {
                NavigationStack {
                    Form {
                        Section("Параметры команды") {
                            TextField("Название (например, Питание)", text: $newTitle)
                            TextField("Код / Payload (например, 0x20DF10EF)", text: $newPayload)
                            Picker("Формат", selection: $newFormat) {
                                ForEach(CodeFormat.allCases) { fmt in
                                    Text(fmt.rawValue).tag(fmt)
                                }
                            }
                            Stepper("Повторений: \(newRepeatCount)", value: $newRepeatCount, in: 1...10)
                            TextField("Описание / заметка", text: $newNote)
                        }
                    }
                    .navigationTitle("Новая команда")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Отмена") {
                                showingAddCommand = false
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Сохранить") {
                                if let id = activeProfile?.id {
                                    store.addCommand(
                                        to: id,
                                        title: newTitle,
                                        payload: newPayload,
                                        format: newFormat,
                                        note: newNote,
                                        repeatCount: newRepeatCount
                                    )
                                }
                                newTitle = ""
                                newPayload = ""
                                newNote = ""
                                newRepeatCount = 1
                                showingAddCommand = false
                            }
                        }
                    }
                }
            }
        }
    }
}

struct ConnectionsView: View {
    @EnvironmentObject private var store: OmniRemoteStore
    @State private var showingNewProfile = false
    @State private var selectedCategoryFilter: DeviceCategory? = nil

    @State private var name = ""
    @State private var room = "Гостиная"
    @State private var category: DeviceCategory = .tv
    @State private var channel: TransportChannel = .tcpSocket
    @State private var host = "192.168.1.100"
    @State private var portText = "9000"
    @State private var path = "/api/command"

    private var visibleConnections: [ConnectionProfile] {
        guard let filter = selectedCategoryFilter else { return store.connections }
        return store.connections.filter { $0.category == filter }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("Фильтр по категории") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            Button("Все") {
                                selectedCategoryFilter = nil
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(selectedCategoryFilter == nil ? .accentColor : .gray.opacity(0.25))

                            ForEach(DeviceCategory.allCases) { cat in
                                Button(cat.rawValue) {
                                    selectedCategoryFilter = cat
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(selectedCategoryFilter == cat ? .accentColor : .gray.opacity(0.25))
                            }
                        }
                        .padding(.vertical, 2)
                    }
                }

                Section("Профили подключений (\(visibleConnections.count))") {
                    ForEach(visibleConnections) { item in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Image(systemName: item.channel.icon)
                                    .foregroundStyle(.tint)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.name)
                                        .font(.headline)
                                    Text("\(item.room) • \(item.category.rawValue)")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text(item.isConnected ? "Онлайн" : "Офлайн")
                                    .font(.caption.bold())
                                    .foregroundStyle(item.isConnected ? .green : .secondary)
                            }

                            Text("\(item.channel.rawValue) • \(item.host):\(item.port) • \(item.pathOrTopic)")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            HStack {
                                Button("Выбрать пульт") {
                                    store.selectedConnectionID = item.id
                                    store.appendLog(severity: .info, profileName: item.name, message: "Выбран активным профилем")
                                }
                                .buttonStyle(.bordered)
                                .controlSize(.small)

                                Button(item.isConnected ? "Разорвать" : "Подключить") {
                                    store.toggleConnection(for: item.id)
                                }
                                .buttonStyle(.bordered)
                                .controlSize(.small)

                                Spacer()

                                Text("Команд: \(item.commands.count)")
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Устройства и сеть")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingNewProfile = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingNewProfile) {
                NavigationStack {
                    Form {
                        Section("Основное") {
                            TextField("Название устройства", text: $name)
                            TextField("Комната / зона", text: $room)
                            Picker("Категория", selection: $category) {
                                ForEach(DeviceCategory.allCases) { cat in
                                    Text(cat.rawValue).tag(cat)
                                }
                            }
                        }

                        Section("Канал и адрес") {
                            Picker("Протокол / канал", selection: $channel) {
                                ForEach(TransportChannel.allCases) { ch in
                                    Text(ch.rawValue).tag(ch)
                                }
                            }
                            Text(channel.descriptionText)
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            TextField("Хост / IP / адрес", text: $host)
                            TextField("Порт", text: $portText)
                                .keyboardType(.numberPad)
                            TextField("Путь / Топик / Канал", text: $path)
                        }
                    }
                    .navigationTitle("Новый профиль")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Отмена") {
                                showingNewProfile = false
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Добавить") {
                                let parsedPort = Int(portText) ?? channel.defaultPort
                                store.addConnection(
                                    name: name,
                                    room: room,
                                    category: category,
                                    channel: channel,
                                    host: host,
                                    port: parsedPort,
                                    pathOrTopic: path
                                )
                                name = ""
                                showingNewProfile = false
                            }
                        }
                    }
                }
            }
        }
    }
}

struct MacrosAndLogsView: View {
    @EnvironmentObject private var store: OmniRemoteStore
    @State private var selectedSeverity: LogSeverity? = nil
    @State private var logSearch: String = ""

    private var filteredLogs: [LogEntry] {
        store.logs.filter { entry in
            let matchesSeverity = selectedSeverity == nil || entry.severity == selectedSeverity
            let trimmed = logSearch.trimmingCharacters(in: .whitespacesAndNewlines)
            let matchesText = trimmed.isEmpty ||
                entry.message.localizedCaseInsensitiveContains(trimmed) ||
                entry.profileName.localizedCaseInsensitiveContains(trimmed) ||
                entry.timestamp.localizedCaseInsensitiveContains(trimmed)
            return matchesSeverity && matchesText
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("Сценарии и макросы") {
                    ForEach(store.macros) { macro in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(macro.name)
                                        .font(.headline)
                                    Text(macro.summary)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Button("Запустить") {
                                    store.runMacro(macro)
                                }
                                .buttonStyle(.borderedProminent)
                                .controlSize(.small)
                            }

                            Text("Шагов: \(macro.steps.count) • \(macro.steps.map(\.commandTitle).joined(separator: " → "))")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 3)
                    }
                }

                Section("Фильтр журнала") {
                    Picker("Уровень", selection: $selectedSeverity) {
                        Text("Все").tag(Optional<LogSeverity>.none)
                        ForEach(LogSeverity.allCases) { sev in
                            Text(sev.rawValue).tag(Optional(sev))
                        }
                    }
                    .pickerStyle(.segmented)

                    HStack {
                        Button("Очистить лог", role: .destructive) {
                            store.clearLogs()
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.small)

                        Spacer()

                        Text("Записей: \(filteredLogs.count)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Журнал событий и логов") {
                    if filteredLogs.isEmpty {
                        Text("Записей по текущему фильтру нет")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(filteredLogs) { entry in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: entry.severity.icon)
                                    .foregroundStyle(colorForSeverity(entry.severity))
                                    .padding(.top, 2)

                                VStack(alignment: .leading, spacing: 2) {
                                    HStack {
                                        Text(entry.timestamp)
                                            .font(.caption.monospacedDigit())
                                            .foregroundStyle(.secondary)
                                        Text(entry.severity.rawValue)
                                            .font(.caption2.bold())
                                        Text("• \(entry.profileName)")
                                            .font(.caption.bold())
                                    }
                                    Text(entry.message)
                                        .font(.caption)
                                        .foregroundStyle(.primary)
                                }
                            }
                            .padding(.vertical, 2)
                        }
                    }
                }
            }
            .searchable(text: $logSearch, prompt: "Поиск по логам")
            .navigationTitle("Макросы и логи")
        }
    }

    private func colorForSeverity(_ severity: LogSeverity) -> Color {
        switch severity {
        case .info: return .blue
        case .success: return .green
        case .warning: return .orange
        case .error: return .red
        }
    }
}

struct LogoAndSettingsView: View {
    @EnvironmentObject private var store: OmniRemoteStore

    var body: some View {
        NavigationStack {
            List {
                Section("Эмблема проекта") {
                    VStack(spacing: 12) {
                        Image("AppIcon")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 190, height: 190)
                            .clipShape(RoundedRectangle(cornerRadius: 34, style: .continuous))
                            .shadow(radius: 8)

                        Text("OmniRemote")
                            .font(.title3.bold())

                        Text("Изображение подгружается из Assets.xcassets (AppIcon)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }

                Section("Настройки клиента") {
                    Toggle("Автопереподключение", isOn: $store.autoReconnect)
                    Toggle("Тактильный отклик", isOn: $store.hapticFeedbackEnabled)
                    Toggle("Показывать коды и payload в списке", isOn: $store.showRawPayloads)
                }

                Section("Управление данными") {
                    Button("Сбросить профили и макросы к стандарту") {
                        store.loadDefaultData()
                    }
                }
            }
            .navigationTitle("Арт и настройки")
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            RemoteControlView()
                .tabItem {
                    Label("Пульт", systemImage: "remote.fill")
                }

            ConnectionsView()
                .tabItem {
                    Label("Устройства", systemImage: "network")
                }

            MacrosAndLogsView()
                .tabItem {
                    Label("Логи", systemImage: "list.bullet.rectangle")
                }

            LogoAndSettingsView()
                .tabItem {
                    Label("Арт", systemImage: "photo")
                }
        }
    }
}

@main
struct OmniRemoteApp: App {
    @StateObject private var store = OmniRemoteStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}

