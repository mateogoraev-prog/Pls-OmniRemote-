import SwiftUI

// MARK: - Device Domain & Catalog

enum DeviceKind: String, CaseIterable, Identifiable, Codable {
    case tv = "Телевизоры"
    case scooter = "Электросамокаты"
    case car = "Автомобили"
    case smartBoard = "Школьные доски"
    case cinemaScreen = "Кинотеатры и проекторы"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .tv: return "tv.fill"
        case .scooter: return "scooter"
        case .car: return "car.fill"
        case .smartBoard: return "rectangle.inset.filled.and.person.filled"
        case .cinemaScreen: return "film.fill"
        }
    }

    var accent: Color {
        switch self {
        case .tv: return .cyan
        case .scooter: return .mint
        case .car: return Color(red: 1.0, green: 0.32, blue: 0.45)
        case .smartBoard: return .yellow
        case .cinemaScreen: return .purple
        }
    }
}

enum TransportProtocol: String, CaseIterable, Identifiable, Codable {
    case wifiRest = "Wi-Fi / HTTP"
    case tcpStream = "TCP Socket"
    case udpBus = "UDP Datagram"
    case bleGatt = "Bluetooth LE"
    case irBlaster = "IR / CEC"
    case canObd = "CAN / Telemetry"

    var id: String { rawValue }
}

struct BrandPreset: Identifiable, Hashable, Codable {
    var id: String
    var kind: DeviceKind
    var brand: String
    var modelHint: String
    var defaultProtocol: TransportProtocol
    var defaultHost: String
    var defaultPort: Int
    var defaultEndpoint: String
    var quickActions: [DeviceCommand]
}

struct DeviceCommand: Identifiable, Hashable, Codable {
    var id: UUID = UUID()
    var title: String
    var subtitle: String
    var payload: String
    var categoryTag: String
    var isDanger: Bool = false
}

struct ManagedDevice: Identifiable, Hashable, Codable {
    var id: UUID = UUID()
    var customName: String
    var roomOrZone: String
    var preset: BrandPreset
    var host: String
    var port: Int
    var endpoint: String
    var isOnline: Bool
    var batteryOrSignal: Int
    var speedOrLevel: Double
    var extraCommands: [DeviceCommand] = []

    var allCommands: [DeviceCommand] {
        preset.quickActions + extraCommands
    }
}

struct MacroSequence: Identifiable, Hashable, Codable {
    var id: UUID = UUID()
    var title: String
    var description: String
    var steps: [String]
}

struct ActivityLogItem: Identifiable, Hashable, Codable {
    var id: UUID = UUID()
    var timeText: String
    var level: String
    var deviceName: String
    var detail: String
}

enum BrandCatalog {
    static let allPresets: [BrandPreset] = [
        // Телевизоры
        BrandPreset(
            id: "tv-samsung", kind: .tv, brand: "Samsung", modelHint: "SmartThings / Tizen / IR",
            defaultProtocol: .wifiRest, defaultHost: "192.168.1.41", defaultPort: 8001, defaultEndpoint: "/api/v2/keys",
            quickActions: [
                DeviceCommand(title: "Питание", subtitle: "Вкл / Выкл ТВ", payload: "KEY_POWER", categoryTag: "Питание"),
                DeviceCommand(title: "Громкость +", subtitle: "Увеличить звук", payload: "KEY_VOLUP", categoryTag: "Звук"),
                DeviceCommand(title: "Громкость -", subtitle: "Уменьшить звук", payload: "KEY_VOLDOWN", categoryTag: "Звук"),
                DeviceCommand(title: "HDMI 1", subtitle: "Переключить вход", payload: "KEY_HDMI1", categoryTag: "Вход"),
                DeviceCommand(title: "Домой", subtitle: "Smart Hub", payload: "KEY_HOME", categoryTag: "Навигация"),
                DeviceCommand(title: "OK / Выбор", subtitle: "Подтвердить", payload: "KEY_ENTER", categoryTag: "Навигация")
            ]
        ),
        BrandPreset(
            id: "tv-lg", kind: .tv, brand: "LG", modelHint: "webOS / ThinQ / IR",
            defaultProtocol: .wifiRest, defaultHost: "192.168.1.42", defaultPort: 3000, defaultEndpoint: "/webos/cmd",
            quickActions: [
                DeviceCommand(title: "Питание", subtitle: "Toggle Power", payload: "LG_POWER", categoryTag: "Питание"),
                DeviceCommand(title: "Mute", subtitle: "Без звука", payload: "LG_MUTE", categoryTag: "Звук"),
                DeviceCommand(title: "HDMI 2", subtitle: "Вход приставки", payload: "LG_INPUT_HDMI2", categoryTag: "Вход"),
                DeviceCommand(title: "Настройки", subtitle: "Быстрое меню", payload: "LG_QMENU", categoryTag: "Меню")
            ]
        ),
        BrandPreset(
            id: "tv-sony", kind: .tv, brand: "Sony", modelHint: "Bravia / Google TV / IR-CC",
            defaultProtocol: .irBlaster, defaultHost: "192.168.1.43", defaultPort: 80, defaultEndpoint: "/sony/ircc",
            quickActions: [
                DeviceCommand(title: "Питание", subtitle: "Bravia Power", payload: "AAAAAQAAAAEAAAAVAw==", categoryTag: "Питание"),
                DeviceCommand(title: "HDMI 1", subtitle: "Вход 1", payload: "AAAAAgAAABoAAABaAw==", categoryTag: "Вход"),
                DeviceCommand(title: "Громкость +", subtitle: "Vol +", payload: "AAAAAQAAAAEAAAASAw==", categoryTag: "Звук")
            ]
        ),
        BrandPreset(
            id: "tv-hisense-tcl", kind: .tv, brand: "Hisense / TCL", modelHint: "VIDAA / Google TV",
            defaultProtocol: .wifiRest, defaultHost: "192.168.1.44", defaultPort: 36673, defaultEndpoint: "/remote/key",
            quickActions: [
                DeviceCommand(title: "Питание", subtitle: "Power Toggle", payload: "PWR", categoryTag: "Питание"),
                DeviceCommand(title: "YouTube / Media", subtitle: "Медиаменю", payload: "MEDIA_MENU", categoryTag: "Медиа"),
                DeviceCommand(title: "Назад", subtitle: "Return", payload: "BACK", categoryTag: "Навигация")
            ]
        ),
        BrandPreset(
            id: "tv-xiaomi-philips-panasonic", kind: .tv, brand: "Xiaomi / Philips / Panasonic", modelHint: "PatchWall / Ambilight / Viera",
            defaultProtocol: .tcpStream, defaultHost: "192.168.1.45", defaultPort: 6466, defaultEndpoint: "/tv/control",
            quickActions: [
                DeviceCommand(title: "Питание", subtitle: "Вкл / Выкл", payload: "POWER_TOGGLE", categoryTag: "Питание"),
                DeviceCommand(title: "Ambilight / Картинка", subtitle: "Режим экрана", payload: "PIC_MODE_VIVID", categoryTag: "Экран"),
                DeviceCommand(title: "Источник", subtitle: "Выбор сигнала", payload: "SOURCE_CYCLE", categoryTag: "Вход")
            ]
        ),

        // Электросамокаты
        BrandPreset(
            id: "sc-ninebot", kind: .scooter, brand: "Ninebot / Segway", modelHint: "Max G2 / F2 / KickScooter BLE",
            defaultProtocol: .bleGatt, defaultHost: "NINEBOT-BLE-01", defaultPort: 0, defaultEndpoint: "6E400002-B5A3-F393-E0A9-E50E24DCCA9E",
            quickActions: [
                DeviceCommand(title: "Блокировка мотора", subtitle: "Противоугонный блок", payload: "LOCK_MOTOR:ON", categoryTag: "Безопасность"),
                DeviceCommand(title: "Снять блокировку", subtitle: "Разблокировать", payload: "LOCK_MOTOR:OFF", categoryTag: "Безопасность"),
                DeviceCommand(title: "Фара ВКЛ/ВЫКЛ", subtitle: "Передний свет", payload: "HEADLIGHT:TOGGLE", categoryTag: "Свет"),
                DeviceCommand(title: "Режим Sport", subtitle: "Макс. тяга", payload: "RIDE_MODE:SPORT", categoryTag: "Режим"),
                DeviceCommand(title: "Режим Eco", subtitle: "Экономия батареи", payload: "RIDE_MODE:ECO", categoryTag: "Режим"),
                DeviceCommand(title: "Звонок / Сигнал", subtitle: "Звуковой сигнал", payload: "BELL_RING", categoryTag: "Сигнал")
            ]
        ),
        BrandPreset(
            id: "sc-xiaomi", kind: .scooter, brand: "Xiaomi", modelHint: "Scooter 4 / Pro 2 / Ultra",
            defaultProtocol: .bleGatt, defaultHost: "MI-SCOOTER-01", defaultPort: 0, defaultEndpoint: "MI_CTRL_CHAR",
            quickActions: [
                DeviceCommand(title: "Блокировка колеса", subtitle: "Блок привода", payload: "MI_LOCK:1", categoryTag: "Безопасность"),
                DeviceCommand(title: "Круиз-контроль", subtitle: "Поддержка скорости", payload: "MI_CRUISE:TOGGLE", categoryTag: "Движение"),
                DeviceCommand(title: "Подсветка", subtitle: "Габариты и стоп", payload: "MI_LIGHT:TOGGLE", categoryTag: "Свет")
            ]
        ),
        BrandPreset(
            id: "sc-kugoo-dualtron-kaabo", kind: .scooter, brand: "Kugoo / Dualtron / Kaabo", modelHint: "KuKirin / Dualtron / Wolf King",
            defaultProtocol: .udpBus, defaultHost: "192.168.4.1", defaultPort: 4210, defaultEndpoint: "/controller/cmd",
            quickActions: [
                DeviceCommand(title: "Dual Motor", subtitle: "Полный привод 2WD/4WD", payload: "DRIVE:DUAL", categoryTag: "Привод"),
                DeviceCommand(title: "Single Motor", subtitle: "Один мотор", payload: "DRIVE:SINGLE", categoryTag: "Привод"),
                DeviceCommand(title: "Турбо-режим", subtitle: "Повышенная мощность", payload: "GEAR:TURBO", categoryTag: "Режим"),
                DeviceCommand(title: "Сигнализация", subtitle: "Тревога / бип", payload: "ALARM:PULSE", categoryTag: "Сигнал", isDanger: true)
            ]
        ),

        // Автомобили разных марок
        BrandPreset(
            id: "car-tesla", kind: .car, brand: "Tesla", modelHint: "Model 3 / Model Y / Model S / Cybertruck",
            defaultProtocol: .wifiRest, defaultHost: "192.168.1.110", defaultPort: 443, defaultEndpoint: "/api/1/vehicles/cmd",
            quickActions: [
                DeviceCommand(title: "Климат 21°C", subtitle: "Включить салонный климат", payload: "AUTO_CONDITIONING_START:21", categoryTag: "Климат"),
                DeviceCommand(title: "Открыть багажник", subtitle: "Задний багажник", payload: "ACTUATE_TRUNK:REAR", categoryTag: "Кузов"),
                DeviceCommand(title: "Моргнуть / Бип", subtitle: "Найти авто на парковке", payload: "FLASH_LIGHTS_AND_HONK", categoryTag: "Сигнал"),
                DeviceCommand(title: "Sentry Mode", subtitle: "Режим охраны", payload: "SET_SENTRY_MODE:ON", categoryTag: "Охрана")
            ]
        ),
        BrandPreset(
            id: "car-bmw-mercedes-audi", kind: .car, brand: "BMW / Mercedes-Benz / Audi", modelHint: "iDrive / MBUX / MMI / CAN",
            defaultProtocol: .canObd, defaultHost: "192.168.1.112", defaultPort: 35000, defaultEndpoint: "/can/body",
            quickActions: [
                DeviceCommand(title: "Прогрев / Вентиляция", subtitle: "Стояночный климат", payload: "CLIMATE_PRECOND:START", categoryTag: "Климат"),
                DeviceCommand(title: "Ambient Light", subtitle: "Неоновая подсветка салона", payload: "AMBIENT_COLOR:CYAN_RED", categoryTag: "Салон"),
                DeviceCommand(title: "Сложить зеркала", subtitle: "Зеркала заднего вида", payload: "MIRRORS:FOLD", categoryTag: "Кузов"),
                DeviceCommand(title: "Статус дверей", subtitle: "Опрос замков и стёкол", payload: "QUERY_DOORS_STATE", categoryTag: "Диагностика")
            ]
        ),
        BrandPreset(
            id: "car-toyota-hyundai-zeekr", kind: .car, brand: "Toyota / Hyundai / Zeekr", modelHint: "Connected / Bluelink / Zeekr OS",
            defaultProtocol: .wifiRest, defaultHost: "192.168.1.115", defaultPort: 8443, defaultEndpoint: "/vehicle/remote",
            quickActions: [
                DeviceCommand(title: "Дистанционный запуск", subtitle: "Подготовка двигателя/сети", payload: "REMOTE_START:ON", categoryTag: "Питание"),
                DeviceCommand(title: "Подогрев сидений", subtitle: "Водитель и пассажир", payload: "SEAT_HEAT:LEVEL2", categoryTag: "Климат"),
                DeviceCommand(title: "Запереть авто", subtitle: "Центральный замок", payload: "DOOR_LOCK:ALL", categoryTag: "Охрана")
            ]
        ),

        // Школьные доски
        BrandPreset(
            id: "board-smart", kind: .smartBoard, brand: "SMART Board", modelHint: "MX / GX / 6000S / SMART Ink",
            defaultProtocol: .wifiRest, defaultHost: "192.168.10.20", defaultPort: 8080, defaultEndpoint: "/board/api",
            quickActions: [
                DeviceCommand(title: "Очистить холст", subtitle: "Очистить текущую страницу", payload: "CANVAS_CLEAR", categoryTag: "Холст"),
                DeviceCommand(title: "Маркер: Красный", subtitle: "Перо толщиной 4px", payload: "PEN_SET:RED:4", categoryTag: "Инструменты"),
                DeviceCommand(title: "Маркер: Синий", subtitle: "Перо толщиной 4px", payload: "PEN_SET:BLUE:4", categoryTag: "Инструменты"),
                DeviceCommand(title: "Заморозить экран", subtitle: "Freeze display", payload: "SCREEN_FREEZE:TOGGLE", categoryTag: "Экран"),
                DeviceCommand(title: "Spotlight", subtitle: "Прожектор на фрагменте", payload: "TOOL_SPOTLIGHT:ON", categoryTag: "Презентация")
            ]
        ),
        BrandPreset(
            id: "board-promethean-viewsonic-epson", kind: .smartBoard, brand: "Promethean / ViewSonic / Epson", modelHint: "ActivPanel / myViewBoard / BrightLink",
            defaultProtocol: .tcpStream, defaultHost: "192.168.10.25", defaultPort: 9100, defaultEndpoint: "/panel/control",
            quickActions: [
                DeviceCommand(title: "Источник ПК / HDMI", subtitle: "Переключить на ноутбук учителя", payload: "INPUT_PC_HDMI", categoryTag: "Источник"),
                DeviceCommand(title: "Скриншот доски", subtitle: "Сохранить кадр урока", payload: "CAPTURE_SNAPSHOT", categoryTag: "Запись"),
                DeviceCommand(title: "Затемнить экран", subtitle: "AV Mute / Blank", payload: "AV_MUTE:ON", categoryTag: "Экран")
            ]
        ),

        // Кинотеатры и проекторы
        BrandPreset(
            id: "cinema-hall-screen", kind: .cinemaScreen, brand: "Cinema Hall / DCP & Masking", modelHint: "Зал 1 • Маскировка 16:9 / 2.39:1 / Свет",
            defaultProtocol: .tcpStream, defaultHost: "192.168.50.10", defaultPort: 43721, defaultEndpoint: "/hall/automation",
            quickActions: [
                DeviceCommand(title: "Формат Scope 2.39:1", subtitle: "Раздвинуть шторки киноформата", payload: "MASK_RATIO:239", categoryTag: "Экран"),
                DeviceCommand(title: "Формат Flat 1.85:1", subtitle: "Классический формат", payload: "MASK_RATIO:185", categoryTag: "Экран"),
                DeviceCommand(title: "Свет зала: Сеанс", subtitle: "Плавное затемнение", payload: "HOUSE_LIGHTS:DIM_5", categoryTag: "Свет зала"),
                DeviceCommand(title: "Свет зала: Антракт", subtitle: "Мягкий свет в зале", payload: "HOUSE_LIGHTS:WARM_60", categoryTag: "Свет зала"),
                DeviceCommand(title: "Play / Pause сеанс", subtitle: "Воспроизведение / пауза", payload: "PLAYBACK:TOGGLE", categoryTag: "Плеер")
            ]
        ),
        BrandPreset(
            id: "proj-epson-sony-barco", kind: .cinemaScreen, brand: "Epson / Sony / Barco Projectors", modelHint: "Лазерный проектор / Lens Shift / Shutter",
            defaultProtocol: .udpBus, defaultHost: "192.168.50.15", defaultPort: 3629, defaultEndpoint: "/proj/esc-vp21",
            quickActions: [
                DeviceCommand(title: "Шторка объектива", subtitle: "Закрыть / открыть луч", payload: "SHUTTER:TOGGLE", categoryTag: "Оптика"),
                DeviceCommand(title: "Фокус +", subtitle: "Подстройка резкости", payload: "LENS_FOCUS:PLUS", categoryTag: "Оптика"),
                DeviceCommand(title: "Лампа / Лазер High", subtitle: "Полная яркость", payload: "POWER_MODE:HIGH", categoryTag: "Яркость")
            ]
        )
    ]
}

// MARK: - Store

@MainActor
final class OmniHubStore: ObservableObject {
    @Published var devices: [ManagedDevice] = []
    @Published var macros: [MacroSequence] = []
    @Published var logs: [ActivityLogItem] = []
    @Published var selectedDeviceID: UUID?
    @Published var wallpaperOpacity: Double = 0.24
    @Published var wallpaperBlur: Double = 10.0
    @Published var liveNetworkMode: Bool = true

    init() {
        resetToDefaults()
    }

    var selectedDevice: ManagedDevice? {
        get {
            guard let id = selectedDeviceID else { return devices.first }
            return devices.first(where: { $0.id == id }) ?? devices.first
        }
        set {
            guard let val = newValue,
                  let idx = devices.firstIndex(where: { $0.id == val.id }) else { return }
            devices[idx] = val
        }
    }

    private func nowTime() -> String {
        let f = DateFormatter()
        f.dateFormat = "HH:mm:ss"
        return f.string(from: Date())
    }

    func log(_ level: String, device: String, detail: String) {
        logs.insert(
            ActivityLogItem(timeText: nowTime(), level: level, deviceName: device, detail: detail),
            at: 0
        )
        if logs.count > 300 {
            logs.removeLast(logs.count - 300)
        }
    }

    func resetToDefaults() {
        let initialPresets = [
            "tv-samsung",
            "sc-ninebot",
            "car-tesla",
            "board-smart",
            "cinema-hall-screen"
        ].compactMap { id in BrandCatalog.allPresets.first(where: { $0.id == id }) }

        let rooms = ["Гостиная", "Улица / Двор", "Паркинг", "Кабинет 302", "Зал №1"]

        devices = initialPresets.enumerated().map { idx, preset in
            ManagedDevice(
                customName: "\(preset.brand) \(preset.kind.rawValue.dropLast())",
                roomOrZone: rooms[idx % rooms.count],
                preset: preset,
                host: preset.defaultHost,
                port: preset.defaultPort,
                endpoint: preset.defaultEndpoint,
                isOnline: true,
                batteryOrSignal: 92 - idx * 4,
                speedOrLevel: preset.kind == .scooter ? 25.0 : 50.0
            )
        }

        macros = [
            MacroSequence(
                title: "Вечерний кинопоказ",
                description: "Приглушает свет в зале, ставит формат Scope 2.39:1 и готовит ТВ/экран",
                steps: ["Свет зала: Сеанс", "Формат Scope 2.39:1", "Play / Pause сеанс"]
            ),
            MacroSequence(
                title: "Подготовка к уроку",
                description: "Очищает школьную доску, включает маркер и переключает источник",
                steps: ["Очистить холст", "Маркер: Синий", "Источник ПК / HDMI"]
            ),
            MacroSequence(
                title: "Поездка на самокате",
                description: "Снимает блокировку мотора, включает фару и переводит в рабочий режим",
                steps: ["Снять блокировку", "Фара ВКЛ/ВЫКЛ", "Режим Sport"]
            ),
            MacroSequence(
                title: "Выезд на авто",
                description: "Включает климат 21°C, складывает зеркала и проверяет статус",
                steps: ["Климат 21°C", "Сложить зеркала", "Моргнуть / Бип"]
            )
        ]

        selectedDeviceID = devices.first?.id
        logs = []
        log("OK", device: "OmniRemote", detail: "Загружено \(devices.count) устройств и \(BrandCatalog.allPresets.count) пресетов марок")
    }

    func addDeviceFromPreset(_ preset: BrandPreset, name: String, room: String, host: String, port: Int, endpoint: String) {
        let finalName = name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? "\(preset.brand)"
            : name.trimmingCharacters(in: .whitespacesAndNewlines)

        let item = ManagedDevice(
            customName: finalName,
            roomOrZone: room.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Основная зона" : room,
            preset: preset,
            host: host.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? preset.defaultHost : host,
            port: port,
            endpoint: endpoint.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? preset.defaultEndpoint : endpoint,
            isOnline: true,
            batteryOrSignal: 96,
            speedOrLevel: 35
        )
        devices.append(item)
        selectedDeviceID = item.id
        log("OK", device: finalName, detail: "Добавлен профиль \(preset.brand) (\(preset.kind.rawValue))")
    }

    func addCustomCommand(to deviceID: UUID, title: String, subtitle: String, payload: String, tag: String) {
        guard let idx = devices.firstIndex(where: { $0.id == deviceID }) else { return }
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanPayload = payload.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty, !cleanPayload.isEmpty else { return }

        devices[idx].extraCommands.append(
            DeviceCommand(
                title: cleanTitle,
                subtitle: subtitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Пользовательская команда" : subtitle,
                payload: cleanPayload,
                categoryTag: tag.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Своё" : tag
            )
        )
        log("OK", device: devices[idx].customName, detail: "Добавлена команда «\(cleanTitle)»")
    }

    func toggleOnline(for deviceID: UUID) {
        guard let idx = devices.firstIndex(where: { $0.id == deviceID }) else { return }
        devices[idx].isOnline.toggle()
        let status = devices[idx].isOnline ? "Онлайн" : "Офлайн"
        log(devices[idx].isOnline ? "OK" : "WARN", device: devices[idx].customName, detail: "Статус: \(status)")
    }

    func updateLevel(for deviceID: UUID, newValue: Double) {
        guard let idx = devices.firstIndex(where: { $0.id == deviceID }) else { return }
        devices[idx].speedOrLevel = newValue
        log("INFO", device: devices[idx].customName, detail: "Установлено значение: \(Int(newValue))")
    }

    func executeCommand(_ cmd: DeviceCommand, on device: ManagedDevice) {
        log("CMD", device: device.customName, detail: "[\(device.preset.defaultProtocol.rawValue)] \(cmd.title) → \(cmd.payload)")

        guard liveNetworkMode,
              device.preset.defaultProtocol == .wifiRest,
              let url = URL(string: "http://\(device.host):\(device.port)\(device.endpoint.hasPrefix("/") ? "" : "/")\(device.endpoint)") else {
            return
        }

        var request = URLRequest(url: url, timeoutInterval: 2.5)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let body: [String: Any] = [
            "device": device.customName,
            "brand": device.preset.brand,
            "command": cmd.title,
            "payload": cmd.payload
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        Task {
            do {
                let (_, response) = try await URLSession.shared.data(for: request)
                let code = (response as? HTTPURLResponse)?.statusCode ?? 200
                await MainActor.run {
                    self.log("NET", device: device.customName, detail: "HTTP \(code) для «\(cmd.title)»")
                }
            } catch {
                await MainActor.run {
                    self.log("SIM", device: device.customName, detail: "Локальная симуляция «\(cmd.title)» (хост недоступен)")
                }
            }
        }
    }

    func runMacro(_ macro: MacroSequence) {
        let target = selectedDevice?.customName ?? "Система"
        log("MACRO", device: target, detail: "Старт «\(macro.title)» (\(macro.steps.count) шагов)")
        for (i, step) in macro.steps.enumerated() {
            log("STEP", device: target, detail: "\(i + 1). \(step)")
        }
    }
}

// MARK: - Neon Wallpaper & Styling

struct NeonWallpaperBackground: View {
    let opacity: Double
    let blurRadius: Double

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.05, blue: 0.10),
                    Color(red: 0.08, green: 0.06, blue: 0.16),
                    Color(red: 0.04, green: 0.08, blue: 0.13)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Image("AppIcon")
                .resizable()
                .scaledToFill()
                .opacity(opacity)
                .blur(radius: blurRadius)
                .allowsHitTesting(false)

            RadialGradient(
                colors: [Color.cyan.opacity(0.16), Color.clear],
                center: .topLeading,
                startRadius: 20,
                endRadius: 340
            )

            RadialGradient(
                colors: [Color(red: 1.0, green: 0.25, blue: 0.45).opacity(0.16), Color.clear],
                center: .bottomTrailing,
                startRadius: 20,
                endRadius: 360
            )
        }
        .ignoresSafeArea()
    }
}

struct NeonCardModifier: ViewModifier {
    var borderAccent: Color = .cyan.opacity(0.45)

    func body(content: Content) -> some View {
        content
            .padding(14)
            .background(.ultraThinMaterial.opacity(0.85))
            .background(Color.black.opacity(0.45))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [borderAccent, Color(red: 1.0, green: 0.3, blue: 0.48).opacity(0.45)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.2
                    )
            )
    }
}

extension View {
    func neonCard(accent: Color = .cyan.opacity(0.45)) -> some View {
        modifier(NeonCardModifier(borderAccent: accent))
    }
}

// MARK: - Screens

struct RemoteHubScreen: View {
    @EnvironmentObject private var store: OmniHubStore
    @State private var selectedKindFilter: DeviceKind? = nil
    @State private var showingAddCmdSheet = false
    @State private var cmdTitle = ""
    @State private var cmdSubtitle = ""
    @State private var cmdPayload = ""
    @State private var cmdTag = "Своё"

    private var filteredDevices: [ManagedDevice] {
        guard let kind = selectedKindFilter else { return store.devices }
        return store.devices.filter { $0.preset.kind == kind }
    }

    private var activeDevice: ManagedDevice? {
        if let current = store.selectedDevice,
           selectedKindFilter == nil || current.preset.kind == selectedKindFilter {
            return current
        }
        return filteredDevices.first ?? store.selectedDevice
    }

    var body: some View {
        NavigationStack {
            ZStack {
                NeonWallpaperBackground(opacity: store.wallpaperOpacity, blurRadius: store.wallpaperBlur)

                ScrollView {
                    VStack(spacing: 16) {
                        // Категории устройств
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                filterChip(title: "Все", icon: "square.grid.2x2.fill", color: .cyan, isSelected: selectedKindFilter == nil) {
                                    selectedKindFilter = nil
                                }
                                ForEach(DeviceKind.allCases) { kind in
                                    filterChip(title: kind.rawValue, icon: kind.symbol, color: kind.accent, isSelected: selectedKindFilter == kind) {
                                        selectedKindFilter = kind
                                        if let first = store.devices.first(where: { $0.preset.kind == kind }) {
                                            store.selectedDeviceID = first.id
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 4)
                        }

                        // Выбор устройства
                        if !filteredDevices.isEmpty {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("УСТРОЙСТВА")
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)

                                ForEach(filteredDevices) { dev in
                                    let isSelected = activeDevice?.id == dev.id
                                    Button {
                                        store.selectedDeviceID = dev.id
                                    } label: {
                                        HStack(spacing: 12) {
                                            Image(systemName: dev.preset.kind.symbol)
                                                .font(.title3)
                                                .foregroundStyle(dev.preset.kind.accent)
                                                .frame(width: 36, height: 36)
                                                .background(dev.preset.kind.accent.opacity(0.15))
                                                .clipShape(RoundedRectangle(cornerRadius: 10))

                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(dev.customName)
                                                    .font(.subheadline.bold())
                                                    .foregroundStyle(.white)
                                                Text("\(dev.preset.brand) • \(dev.roomOrZone) • \(dev.preset.defaultProtocol.rawValue)")
                                                    .font(.caption2)
                                                    .foregroundStyle(.secondary)
                                            }

                                            Spacer()

                                            Text(dev.isOnline ? "ONLINE" : "OFF")
                                                .font(.caption2.bold())
                                                .padding(.horizontal, 8)
                                                .padding(.vertical, 4)
                                                .background(dev.isOnline ? Color.green.opacity(0.22) : Color.gray.opacity(0.22))
                                                .foregroundStyle(dev.isOnline ? .green : .secondary)
                                                .clipShape(Capsule())
                                        }
                                    }
                                    .buttonStyle(.plain)
                                    .padding(8)
                                    .background(isSelected ? Color.white.opacity(0.08) : Color.clear)
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                            }
                            .neonCard()
                        }

                        // Пульт управления активным устройством
                        if let dev = activeDevice {
                            VStack(alignment: .leading, spacing: 14) {
                                HStack {
                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(dev.customName)
                                            .font(.title3.bold())
                                            .foregroundStyle(.white)
                                        Text("\(dev.preset.modelHint) • \(dev.host):\(dev.port)")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Button(dev.isOnline ? "Выкл связь" : "Вкл связь") {
                                        store.toggleOnline(for: dev.id)
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .tint(dev.preset.kind.accent)
                                }

                                // Регулятор (скорость самоката / яркость / громкость / уровень)
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(sliderLabel(for: dev.preset.kind))
                                            .font(.caption.bold())
                                            .foregroundStyle(.secondary)
                                        Spacer()
                                        Text("\(Int(dev.speedOrLevel))")
                                            .font(.caption.bold().monospacedDigit())
                                            .foregroundStyle(dev.preset.kind.accent)
                                    }
                                    Slider(
                                        value: Binding(
                                            get: { dev.speedOrLevel },
                                            set: { store.updateLevel(for: dev.id, newValue: $0) }
                                        ),
                                        in: 0...100,
                                        step: 1
                                    )
                                    .tint(dev.preset.kind.accent)
                                }

                                // Навигационный D-pad для ТВ, досок и киноэкранов
                                if dev.preset.kind == .tv || dev.preset.kind == .smartBoard || dev.preset.kind == .cinemaScreen {
                                    dpadPad(for: dev)
                                }

                                // Кнопки команд марки
                                Text("КОМАНДЫ \(dev.preset.brand.uppercased())")
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)

                                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                                    ForEach(dev.allCommands) { cmd in
                                        Button {
                                            store.executeCommand(cmd, on: dev)
                                        } label: {
                                            VStack(alignment: .leading, spacing: 4) {
                                                HStack {
                                                    Text(cmd.title)
                                                        .font(.callout.bold())
                                                        .foregroundStyle(.white)
                                                        .lineLimit(1)
                                                    Spacer()
                                                    Image(systemName: "bolt.fill")
                                                        .font(.caption2)
                                                        .foregroundStyle(cmd.isDanger ? .red : dev.preset.kind.accent)
                                                }
                                                Text(cmd.subtitle)
                                                    .font(.caption2)
                                                    .foregroundStyle(.secondary)
                                                    .lineLimit(1)
                                                Text(cmd.payload)
                                                    .font(.system(.caption2, design: .monospaced))
                                                    .foregroundStyle(dev.preset.kind.accent.opacity(0.9))
                                                    .lineLimit(1)
                                            }
                                            .padding(12)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Color.white.opacity(0.06))
                                            .clipShape(RoundedRectangle(cornerRadius: 14))
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }

                                Button {
                                    showingAddCmdSheet = true
                                } label: {
                                    Label("Добавить свою команду", systemImage: "plus.circle.fill")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.bordered)
                            }
                            .neonCard(accent: dev.preset.kind.accent.opacity(0.65))
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("OmniRemote")
            .sheet(isPresented: $showingAddCmdSheet) {
                NavigationStack {
                    Form {
                        TextField("Название команды", text: $cmdTitle)
                        TextField("Описание", text: $cmdSubtitle)
                        TextField("Payload / код / команда", text: $cmdPayload)
                        TextField("Тег", text: $cmdTag)
                    }
                    .navigationTitle("Новая команда")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Отмена") { showingAddCmdSheet = false }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Сохранить") {
                                if let id = activeDevice?.id {
                                    store.addCustomCommand(
                                        to: id,
                                        title: cmdTitle,
                                        subtitle: cmdSubtitle,
                                        payload: cmdPayload,
                                        tag: cmdTag
                                    )
                                }
                                cmdTitle = ""
                                cmdSubtitle = ""
                                cmdPayload = ""
                                showingAddCmdSheet = false
                            }
                        }
                    }
                }
            }
        }
    }

    private func sliderLabel(for kind: DeviceKind) -> String {
        switch kind {
        case .tv: return "Громкость / Яркость"
        case .scooter: return "Лимит скорости / Тяга"
        case .car: return "Климат / Уровень заряда-тяга"
        case .smartBoard: return "Яркость панели / Перо"
        case .cinemaScreen: return "Мастер-громкость зала"
        }
    }

    private func filterChip(title: String, icon: String, color: Color, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.caption.bold())
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(isSelected ? color.opacity(0.32) : Color.white.opacity(0.07))
                .foregroundStyle(isSelected ? .white : .secondary)
                .clipShape(Capsule())
                .overlay(
                    Capsule().stroke(isSelected ? color : Color.clear, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private func dpadPad(for dev: ManagedDevice) -> some View {
        VStack(spacing: 8) {
            Button {
                store.executeCommand(DeviceCommand(title: "Вверх", subtitle: "D-Pad Up", payload: "NAV_UP", categoryTag: "D-Pad"), on: dev)
            } label: {
                Image(systemName: "chevron.up.circle.fill").font(.title2)
            }

            HStack(spacing: 20) {
                Button {
                    store.executeCommand(DeviceCommand(title: "Влево", subtitle: "D-Pad Left", payload: "NAV_LEFT", categoryTag: "D-Pad"), on: dev)
                } label: {
                    Image(systemName: "chevron.left.circle.fill").font(.title2)
                }

                Button {
                    store.executeCommand(DeviceCommand(title: "OK", subtitle: "Select", payload: "NAV_OK", categoryTag: "D-Pad"), on: dev)
                } label: {
                    Text("OK").font(.caption.bold()).padding(.horizontal, 14).padding(.vertical, 8).background(Color.cyan.opacity(0.25)).clipShape(Capsule())
                }

                Button {
                    store.executeCommand(DeviceCommand(title: "Вправо", subtitle: "D-Pad Right", payload: "NAV_RIGHT", categoryTag: "D-Pad"), on: dev)
                } label: {
                    Image(systemName: "chevron.right.circle.fill").font(.title2)
                }
            }

            Button {
                store.executeCommand(DeviceCommand(title: "Вниз", subtitle: "D-Pad Down", payload: "NAV_DOWN", categoryTag: "D-Pad"), on: dev)
            } label: {
                Image(systemName: "chevron.down.circle.fill").font(.title2)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .foregroundStyle(.white)
    }
}

struct BrandCatalogScreen: View {
    @EnvironmentObject private var store: OmniHubStore
    @State private var selectedPreset: BrandPreset? = BrandCatalog.allPresets.first
    @State private var customName = ""
    @State private var room = "Гостиная"
    @State private var host = ""
    @State private var portText = ""
    @State private var endpoint = ""
    @State private var addedBanner = false

    var body: some View {
        NavigationStack {
            ZStack {
                NeonWallpaperBackground(opacity: store.wallpaperOpacity, blurRadius: store.wallpaperBlur)

                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(DeviceKind.allCases) { kind in
                            let group = BrandCatalog.allPresets.filter { $0.kind == kind }
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Image(systemName: kind.symbol)
                                        .foregroundStyle(kind.accent)
                                    Text(kind.rawValue.uppercased())
                                        .font(.caption.bold())
                                        .foregroundStyle(.secondary)
                                }

                                ForEach(group) { preset in
                                    Button {
                                        selectedPreset = preset
                                        customName = preset.brand
                                        host = preset.defaultHost
                                        portText = String(preset.defaultPort)
                                        endpoint = preset.defaultEndpoint
                                    } label: {
                                        HStack {
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(preset.brand)
                                                    .font(.headline)
                                                    .foregroundStyle(.white)
                                                Text("\(preset.modelHint) • \(preset.quickActions.count) команд")
                                                    .font(.caption)
                                                    .foregroundStyle(.secondary)
                                            }
                                            Spacer()
                                            Image(systemName: selectedPreset?.id == preset.id ? "checkmark.circle.fill" : "plus.circle")
                                                .foregroundStyle(kind.accent)
                                        }
                                        .padding(10)
                                        .background(Color.white.opacity(selectedPreset?.id == preset.id ? 0.12 : 0.04))
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .neonCard(accent: kind.accent.opacity(0.45))
                        }

                        if let preset = selectedPreset {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("ДОБАВИТЬ УСТРОЙСТВО: \(preset.brand.uppercased())")
                                    .font(.caption.bold())
                                    .foregroundStyle(.cyan)

                                TextField("Имя в списке", text: Binding(
                                    get: { customName.isEmpty ? preset.brand : customName },
                                    set: { customName = $0 }
                                ))
                                .textFieldStyle(.roundedBorder)

                                TextField("Зона / комната", text: $room)
                                    .textFieldStyle(.roundedBorder)

                                TextField("Хост / IP / адрес", text: Binding(
                                    get: { host.isEmpty ? preset.defaultHost : host },
                                    set: { host = $0 }
                                ))
                                .textFieldStyle(.roundedBorder)

                                TextField("Порт", text: Binding(
                                    get: { portText.isEmpty ? String(preset.defaultPort) : portText },
                                    set: { portText = $0 }
                                ))
                                .textFieldStyle(.roundedBorder)
                                .keyboardType(.numberPad)

                                TextField("Путь / топик / характеристика", text: Binding(
                                    get: { endpoint.isEmpty ? preset.defaultEndpoint : endpoint },
                                    set: { endpoint = $0 }
                                ))
                                .textFieldStyle(.roundedBorder)

                                Button {
                                    let p = Int(portText) ?? preset.defaultPort
                                    store.addDeviceFromPreset(
                                        preset,
                                        name: customName.isEmpty ? preset.brand : customName,
                                        room: room,
                                        host: host.isEmpty ? preset.defaultHost : host,
                                        port: p,
                                        endpoint: endpoint.isEmpty ? preset.defaultEndpoint : endpoint
                                    )
                                    addedBanner = true
                                } label: {
                                    Label("Добавить в пульт", systemImage: "plus.app.fill")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.cyan)

                                if addedBanner {
                                    Text("Устройство добавлено во вкладку «Пульт»!")
                                        .font(.caption.bold())
                                        .foregroundStyle(.green)
                                }
                            }
                            .neonCard(accent: .cyan)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Марки и модели")
        }
    }
}

struct MacrosLogsThemeScreen: View {
    @EnvironmentObject private var store: OmniHubStore

    var body: some View {
        NavigationStack {
            ZStack {
                NeonWallpaperBackground(opacity: store.wallpaperOpacity, blurRadius: store.wallpaperBlur)

                ScrollView {
                    VStack(spacing: 16) {
                        // Макросы
                        VStack(alignment: .leading, spacing: 10) {
                            Text("СЦЕНАРИИ И МАКРОСЫ")
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)

                            ForEach(store.macros) { macro in
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(macro.title)
                                                .font(.headline)
                                                .foregroundStyle(.white)
                                            Text(macro.description)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        Button("Запуск") {
                                            store.runMacro(macro)
                                        }
                                        .buttonStyle(.borderedProminent)
                                        .tint(Color(red: 1.0, green: 0.3, blue: 0.48))
                                    }
                                    Text(macro.steps.joined(separator: " → "))
                                        .font(.caption2)
                                        .foregroundStyle(.cyan)
                                }
                                .padding(10)
                                .background(Color.white.opacity(0.05))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                        .neonCard()

                        // Обои и сеть
                        VStack(alignment: .leading, spacing: 10) {
                            Text("ОБОИ И СЕТЕВОЙ РЕЖИМ")
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)

                            Toggle("Реальная отправка HTTP при наличии IP", isOn: $store.liveNetworkMode)
                                .foregroundStyle(.white)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Яркость обоев: \(Int(store.wallpaperOpacity * 100))%")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Slider(value: $store.wallpaperOpacity, in: 0.05...0.65)
                                    .tint(.cyan)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Размытие обоев: \(Int(store.wallpaperBlur)) px")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Slider(value: $store.wallpaperBlur, in: 0...25)
                                    .tint(Color(red: 1.0, green: 0.3, blue: 0.48))
                            }

                            Button("Сбросить список устройств к стандарту") {
                                store.resetToDefaults()
                            }
                            .buttonStyle(.bordered)
                        }
                        .neonCard()

                        // Журнал логов
                        VStack(alignment: .leading, spacing: 10) {
                            Text("ЖУРНАЛ ЛОГОВ (\(store.logs.count))")
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)

                            ForEach(store.logs.prefix(60)) { item in
                                VStack(alignment: .leading, spacing: 2) {
                                    HStack {
                                        Text(item.timeText)
                                            .font(.system(.caption2, design: .monospaced))
                                            .foregroundStyle(.secondary)
                                        Text("[\(item.level)]")
                                            .font(.caption2.bold())
                                            .foregroundStyle(.cyan)
                                        Text(item.deviceName)
                                            .font(.caption.bold())
                                            .foregroundStyle(.white)
                                    }
                                    Text(item.detail)
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                }
                                .padding(.vertical, 4)
                                Divider().overlay(Color.white.opacity(0.08))
                            }
                        }
                        .neonCard()
                    }
                    .padding()
                }
            }
            .navigationTitle("Макросы и логи")
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            RemoteHubScreen()
                .tabItem {
                    Label("Пульт", systemImage: "remote.fill")
                }

            BrandCatalogScreen()
                .tabItem {
                    Label("Марки", systemImage: "square.grid.3x3.fill")
                }

            MacrosLogsThemeScreen()
                .tabItem {
                    Label("Логи", systemImage: "list.bullet.rectangle.fill")
                }
        }
        .preferredColorScheme(.dark)
        .tint(.cyan)
    }
}

@main
struct OmniRemoteApp: App {
    @StateObject private var store = OmniHubStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
