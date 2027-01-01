-- language: Luau, target: Roblox (Kemerovo RP)
-- Gate UI: blocks the legacy script below. Shows project rules, requires
-- reading to the bottom + a 45s timer, then unloads cleanly.
-- Legacy code stays below the early return; none of it executes.

local function init_rules_gate()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local READ_SECONDS = 45
    local BOTTOM_TOLERANCE = 20

    local COLOR_CARD = Color3.fromRGB(20, 21, 27)
    local COLOR_PANEL = Color3.fromRGB(12, 13, 17)
    local COLOR_ACCENT = Color3.fromRGB(255, 82, 82)
    local COLOR_TEXT = Color3.fromRGB(228, 231, 238)
    local COLOR_LOCKED = Color3.fromRGB(66, 68, 78)
    local COLOR_LOCKED_TEXT = Color3.fromRGB(184, 187, 196)
    local COLOR_UNLOCKED = Color3.fromRGB(40, 168, 84)

    local RULES_TEXT = [==[
ОБЩИЕ ПРАВИЛА

1.0 НонРП (НРП)
Не относящееся к ролевой игре поведение: игнорирование отыгровок партнёра, отказ от взаимодействия, использование внутриигровых механик для получения выгоды вне РП-контекста.
Наказание: 15-25m jail / 1d-7d ban

1.1 Помеха РП-процессу
Намеренное создание препятствий для ролевого процесса других игроков. Примеры: блокировка прохода/въезда, хаотичная стрельба в воздух рядом с местом РП, постоянное вмешательство в чужую отыгровку без причины, использование транспорта для тарана мест массового скопления игроков.
Наказание: kick / 15-20m jail / 1d-3d ban

1.2 НонРП Драйв (НРД)
Вождение, невозможное в реальной жизни или не соответствующее дорожным условиям: езда вне дороги, по тротуарам, газонам, ж/д рельсам, заезд в интерьеры зданий.
Наказание: 5-10m jail / 1d ban

1.3 НонРП Внешний вид
Запрещены неэстетичные, нереалистичные и нарушающие политику Roblox элементы внешности. Категорически запрещено: Откровенная и сексуализированная одежда: прозрачная одежда, чрезмерно облегающие наряды, акцентирующие внимание на груди, бёдрах или ягодицах, а также одежда с непристойными надписями или изображениями. Элементы, имитирующие наготу: использование текстур телесного цвета, создающих впечатление отсутствия одежды, изображение сосков, гениталий или чрезмерное выделение ягодичной складки. Нацистская символика и символика ненависти: свастика, красные нарукавные повязки, а также любые комбинации предметов, создающие образ, связанный с нацизмом (например, чёрный костюм + повязка + усы). Аксессуары и костюмы игроков: нечеловеческие конечности, костюмы, не вписывающиеся в РП и не соответствующие реалистичному РП. Для госструктур: кастомная униформа из маркетплейса разрешена, если она не противоречит данному пункту и общим правилам Roblox.
Наказание: 30-40m jail / 1d-3d ban

DM, SK, TK, RVK

2.0 DM (DeathMatch)
Убийство или нанесение урона игроку без ролевой причины (не было словесного конфликта, угрозы, агрессивных действий в ваш адрес). Убийство "за компанию" или "просто так" также попадает под этот пункт.
Наказание: 30-45m jail / 1d-3d ban

2.1 SK (SpawnKill)
Убийство игрока в момент его возрождения на спавне, когда он ещё не может полноценно реагировать.
Наказание: 30-45m jail / 1d-3d ban

2.2 TK (TeamKill)
Убийство или умышленное нанесение урона союзнику по команде.
Наказание: 20-25m jail / 1d-3d ban

2.3 Массовый ДМ
Убийство трёх и более игроков в короткий промежуток времени без должной ролевой причины.
Наказание: 3d-7d-14d ban

2.4 RVK (RevengeKill)
Убийство игрока с целью мести за предыдущую смерть, если с момента инцидента не прошло достаточно времени и не было новой отыгровки конфликта. Запрещено возвращаться на место своей смерти в течение 5 минут (согласно правилу NLR).
Наказание: 20-30m jail / 1d-7d ban

POWERGAMING, БАГОЮЗ И ПО

3.0 PG (PowerGaming)
Выполнение действий, физически невозможных в реальности: победа в рукопашной против 3+ вооружённых противников, прыжки с большой высоты без последствий, преувеличение физических возможностей персонажа.
Наказание: 20-25m jail / 1d-7d ban

3.1 Багоюз (BugAbuse)
Использование недоработок игры для получения преимущества: проход сквозь текстуры, дюп валюты, багоюз анимаций. Случайное попадание в баг должно быть сразу сообщено администрации.
Наказание: Незначительные баги: 3d-7d-14d ban; значительные баги: 14d-30d-60d ban / perm ban

3.2 Обход бана (BanEvade)
Создание нового аккаунта для игры во время действующего наказания.
Наказание: 60d-120d ban (на оба аккаунта) / perm ban

3.3 Использование запрещённого ПО
Использование любого стороннего ПО, читов, скриптов, эксплойтов для получения игрового преимущества. Администрация вправе запросить проверку ПК/телефона, отказ от проверки или выход во время неё приравнивается к признанию вины.
Наказание: perm ban

ПРАВИЛА ЧАТА

4.0 Флуд в чате
Спам более 3 однотипных сообщений подряд в чате.
Наказание: kick

4.1 Оскорбление родных
Любые высказывания, порочащие честь и достоинство родственников игроков, в том числе завуалированные (например, "сирота", "детдомовец", намёки на родителей). Исключение: если это часть согласованного РП-процесса.
Наказание: 3d-7d-14d-30d-60d ban

4.2 Оскорбление игроков
Грубые личные оскорбления, унижение, переход на личности. Исключение — оскорбления в рамках РП-конфликта, но без перехода на реальные национальности, убеждения или родных.
Наказание: 3h-6h-12h / 1d-3d ban

4.3 Оскорбление Администрации
Прямые оскорбления, угрозы или клевета в адрес представителей администрации. Конструктивная критика допустима.
Наказание: 3d-7d-14d-30d ban / perm ban

4.4 Оскорбление проекта
Прямые высказывания с целью унижения проекта, его механик или его команды ("Кемерово говно", "проект помойка"). Конструктивная критика и предложения по улучшению не являются нарушением.
Наказание: 3d-7d-14d-30d ban / perm ban

4.5 MG (MetaGaming)
Использование информации из реальной жизни (из Discord/форума, голосовых чатов вне игры) в игровом процессе.
Наказание: 10-15m jail / 1h-3h ban

4.6 Дискриминация и разжигание ненависти
Запрещены любые высказывания и действия в IC или OOC, направленные на дискриминацию, унижение или разжигание ненависти по признаку пола, гендера, расы, национальности, этнической принадлежности, религии, физиологических особенностей или состояния здоровья. Примеры: пародирование акцентов, шуточные высказывания над религиозными обычаями, оскорбления на фоне дефектов речи.
Наказание: 60-120m jail / 3d-15d ban

5.0 Упоминание наркотических средств
Прямые названия реальных наркотиков в публичных чатах. В рамках РП торговля внутри игры разрешена, но обсуждение реальных веществ запрещено.
Наказание: 10-15m jail

5.1 Упоминание терроризма
Угрозы терактов, призывы к насилию в реальной жизни, обсуждение реальных террористических организаций.
Наказание: 1d-3d ban

5.2 Реклама других проектов
Публикация названий, ссылок на другие игровые проекты (сервера, игры) с целью переманивания игроков.
Наказание: perm ban

5.3 Реклама неофициальных организаций
Создание и приглашение в ОПГ/банды/госструктуры, не прошедшие регистрацию у администрации проекта, если они имеют свой Discord-сервер или иную систему коммуникации вне сервера.
Наказание: 14d-30d ban / perm ban

ERP И УХОД ОТ РП

6.0 ERP (EroticRP)
Запрещены любые действия и отыгровки сексуального характера (обозначения половых актов, домогательства, словесные описания в чате, имитация движений). Допустим только намёк на романтику, но без детализации.
Наказание: 3d-7d-30d-60d ban / perm ban

6.1 Уход от РП
Выход из игры или ресет в момент активного ролевого взаимодействия, перезаход на сервер для избегания последствий, а также игнорирование РП-действий партнёра (включая уход в АФК).
Наказание: 20-25m jail / 1d-7d ban

6.2 Отыгровки в свою сторону
Использование команды /try или /do для получения фактов о другом игроке без его согласия (например: "/try Нашёл в кармане у гражданина пистолет"). Все действия, касающиеся других игроков, должны проходить через взаимную отыгровку.
Наказание: 20-30m jail / 1d ban

6.3 Выдача себя за администрацию
Использование никнеймов, стиля общения, угроз от имени администрации, выдача себя за сотрудника проекта для получения преимущества или запугивания игроков.
Наказание: 3d-7d-14d ban / perm ban

6.4 Обман администрации
Предоставление ложной информации в тикетах, жалобах, при общении с администрацией с целью введения их в заблуждение или получения выгоды.
Наказание: 3d-7d-14d-30d ban / perm ban

6.5 Наручники / Дубинка в ПВП
Запрещено нападать на вооружённого игрока с дубинкой или наручниками в лоб. Разрешено только со спины.
Наказание: 20-25m jail / 1d ban

6.6 NLR
После смерти персонаж забывает все события, произошедшие за последние 15 минут до смерти, а также всю информацию о группе лиц, участвовавшей в его смерти. Запрещено возвращаться на место гибели для мести.
Наказание: 15-25m jail / 1d-3d ban

ПОЛИТИКА, РЕЛИГИЯ, ФРАКЦИИ

7.0 Любое упоминание политики
Используйте код с осторожностью.
Обсуждение реальных политических деятелей, партий, международных конфликтов, выборов и идеологий в любых игровых чатах. Даже в шуточной форме.
Наказание: 1d-3d ban
7.1 Оскорбление религий
Уничижительные высказывания о любых религиозных конфессиях, их символах, обычаях и верующих. В рамках РП допустим конфликт на почве религий, но без перехода на реальные личности и без экстремизма.
Наказание: 1d-3d-7d-14d ban
7.2 Провокация полиции
Умышленный вызов полиции для последующего их байтинга/убийства/похищения.
Наказание: 15-20m jail / 1d ban
7.3 Отыгровка несуществующего снаряжения
Запрещается в устной или текстовой отыгровке заявлять о наличии у персонажа предметов, которых нет в его инвентаре (оружие, броня). Допускаются отыгровки ручки, блокнота и прочих вещей.
Наказание: 20-30m jail / 1d-3d ban
7.4 Отыгровка другой фракции
Запрещается выдавать себя за сотрудника другой фракции, если вы не состоите в этой фракции и не имеете соответствующей роли. Это касается как формы одежды, так и словесных заявлений.
Наказание: 15-20m jail / 12h-1d ban
ПРОВОКАЦИИ, ЗЕЛЁНЫЕ ЗОНЫ И ВЫЗОВЫ АДМИНИСТРАЦИИ
7.5 Запрет на "байт" и провокацию на нарушение правил
Запрещено намеренно провоцировать других игроков на нарушение правил проекта: оскорблять с целью добиться нарушения правил, писать провокационные сообщения в чат с целью получить реакцию и пожаловаться администрации. Провокация приравнивается к нарушению и наказывается наравне с ответным нарушением.
Наказание: 60-90m jail / 3d-30d ban / perm ban
7.6 Запрет на стрельбу в зелёных зонах
Запрещена любая стрельба, применение оружия и агрессивные действия в функциональных зелёных зонах, если это не часть спланированного РП-события с согласованием администрации. Зелёные зоны — это места безопасности, а не поле боя.
Наказание: 15-25m jail / 3h-6h ban
7.7 Запрет на вызов администрации без причины
Запрещено вызывать администрацию без реальной необходимости: для решения бытовых вопросов, для "проверки", для жалоб на мелочи, для демонстрации нарушения, которое можно решить самостоятельно. Администрация — это не служба поддержки по любому поводу.
Наказание: 15-30m jail / 6h-12h ban
]==]

    local function new(class_name, props, parent)
        local instance = Instance.new(class_name)
        for key, value in pairs(props) do
            instance[key] = value
        end
        if parent then
            instance.Parent = parent
        end
        return instance
    end

    -- ScreenGui: CoreGui with fallback to PlayerGui.
    local gui = new("ScreenGui", {
        Name = "KemerovoRulesGate",
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 999999,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })

    local mounted = false
    if type(gethui) == "function" then
        mounted = pcall(function()
            gui.Parent = gethui()
        end)
    end
    if not mounted or not gui.Parent then
        mounted = pcall(function()
            gui.Parent = game:GetService("CoreGui")
        end)
    end
    if not mounted or not gui.Parent then
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    local backdrop = new("Frame", {
        Name = "Backdrop",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        Active = true,
        ZIndex = 1,
    }, gui)

    -- Swallows every click outside the card.
    new("TextButton", {
        Name = "InputBlocker",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        Active = true,
        ZIndex = 2,
    }, backdrop)

    local card = new("Frame", {
        Name = "Card",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.92, 0.88),
        BackgroundColor3 = COLOR_CARD,
        BorderSizePixel = 0,
        ZIndex = 3,
    }, backdrop)

    new("UISizeConstraint", {
        MinSize = Vector2.new(300, 360),
        MaxSize = Vector2.new(680, 600),
    }, card)

    new("UICorner", { CornerRadius = UDim.new(0, 16) }, card)

    new("UIStroke", {
        Color = COLOR_ACCENT,
        Thickness = 1.5,
        Transparency = 0.45,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, card)

    new("UIPadding", {
        PaddingTop = UDim.new(0, 24),
        PaddingBottom = UDim.new(0, 24),
        PaddingLeft = UDim.new(0, 24),
        PaddingRight = UDim.new(0, 24),
    }, card)

    -- First screen: warning.
    local intro = new("Frame", {
        Name = "Intro",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 4,
    }, card)

    new("TextLabel", {
        Name = "Title",
        Size = UDim2.new(1, 0, 0, 86),
        Position = UDim2.fromScale(0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 24,
        TextColor3 = COLOR_ACCENT,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        LineHeight = 1.05,
        Text = "⚠️ ВНИМАНИЕ: НАРУШЕНИЕ ПРАВИЛА ПРОЕКТА 3.3",
        ZIndex = 5,
    }, intro)

    new("TextLabel", {
        Name = "WarningText",
        Size = UDim2.new(1, 0, 1, -(86 + 70)),
        Position = UDim2.new(0, 0, 0, 86),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 18,
        TextColor3 = COLOR_TEXT,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        LineHeight = 1.15,
        Text = "Использование стороннего ПО на сервере строго наказуемо. Запуск данного скрипта нарушает правило 3.3. Окно нельзя закрыть, пока вы не ознакомитесь с правилами проекта.",
        ZIndex = 5,
    }, intro)

    local read_button = new("TextButton", {
        Name = "ReadButton",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.new(0.72, 0, 0, 52),
        BackgroundColor3 = Color3.fromRGB(214, 48, 48),
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextScaled = true,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Text = "Прочитать правила",
        AutoButtonColor = true,
        ZIndex = 5,
    }, intro)
    new("UICorner", { CornerRadius = UDim.new(0, 10) }, read_button)
    new("UITextSizeConstraint", {
        MinTextSize = 11,
        MaxTextSize = 18,
    }, read_button)

    -- Second screen: rules + gated close button.
    local rules_screen = new("Frame", {
        Name = "RulesScreen",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 4,
    }, card)

    new("TextLabel", {
        Name = "RulesHeader",
        Size = UDim2.new(1, 0, 0, 30),
        Position = UDim2.fromScale(0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 19,
        TextColor3 = COLOR_ACCENT,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "ПРАВИЛА ПРОЕКТА KEMEROVO RP",
        ZIndex = 5,
    }, rules_screen)

    local scroll = new("ScrollingFrame", {
        Name = "RulesScroll",
        Position = UDim2.new(0, 0, 0, 40),
        Size = UDim2.new(1, 0, 1, -(40 + 66)),
        BackgroundColor3 = COLOR_PANEL,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = 6,
        ScrollBarImageColor3 = COLOR_ACCENT,
        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        ZIndex = 5,
    }, rules_screen)
    new("UICorner", { CornerRadius = UDim.new(0, 10) }, scroll)

    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 0),
    }, scroll)

    new("Frame", {
        Name = "TopSpacer",
        Size = UDim2.new(1, 0, 0, 12),
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 5,
    }, scroll)

    new("TextLabel", {
        Name = "RulesText",
        Size = UDim2.new(1, -28, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 15,
        TextColor3 = COLOR_TEXT,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        LineHeight = 1.08,
        Text = RULES_TEXT,
        LayoutOrder = 2,
        ZIndex = 6,
    }, scroll)

    new("Frame", {
        Name = "BottomSpacer",
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 5,
    }, scroll)

    local close_button = new("TextButton", {
        Name = "CloseButton",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.new(0.86, 0, 0, 52),
        BackgroundColor3 = COLOR_LOCKED,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextScaled = true,
        TextColor3 = COLOR_LOCKED_TEXT,
        Text = string.format("Прочитайте правила — осталось %d с", READ_SECONDS),
        AutoButtonColor = false,
        ZIndex = 5,
    }, rules_screen)
    new("UICorner", { CornerRadius = UDim.new(0, 10) }, close_button)
    new("UITextSizeConstraint", {
        MinTextSize = 10,
        MaxTextSize = 18,
    }, close_button)

    -- State.
    local reading_started = false
    local scrolled_bottom = false
    local time_left = READ_SECONDS
    local finished = false
    local connections = {}

    local function track(connection)
        table.insert(connections, connection)
        return connection
    end

    local function refresh_close_button()
        if finished then
            return
        end
        if time_left > 0 then
            close_button.Text = string.format("Прочитайте правила — осталось %d с", math.ceil(time_left))
            close_button.BackgroundColor3 = COLOR_LOCKED
            close_button.TextColor3 = COLOR_LOCKED_TEXT
            close_button.AutoButtonColor = false
        elseif not scrolled_bottom then
            close_button.Text = "Прокрутите правила до конца"
            close_button.BackgroundColor3 = COLOR_LOCKED
            close_button.TextColor3 = COLOR_LOCKED_TEXT
            close_button.AutoButtonColor = false
        else
            close_button.Text = "Я прочитал правила — Выгрузить"
            close_button.BackgroundColor3 = COLOR_UNLOCKED
            close_button.TextColor3 = Color3.fromRGB(255, 255, 255)
            close_button.AutoButtonColor = true
        end
    end

    local function update_scrolled_bottom()
        if scrolled_bottom or finished or not reading_started then
            return
        end
        local window_height = scroll.AbsoluteWindowSize.Y
        local canvas_height = scroll.AbsoluteCanvasSize.Y
        if window_height <= 0 or canvas_height <= 0 then
            return
        end
        local max_scroll = math.max(canvas_height - window_height, 0)
        local position_y = math.clamp(scroll.CanvasPosition.Y, 0, max_scroll)
        if max_scroll - position_y <= BOTTOM_TOLERANCE then
            scrolled_bottom = true
            refresh_close_button()
        end
    end

    local function start_reading()
        if reading_started or finished then
            return
        end
        reading_started = true
        intro.Visible = false
        rules_screen.Visible = true
        time_left = READ_SECONDS
        refresh_close_button()

        track(RunService.RenderStepped:Connect(update_scrolled_bottom))

        task.spawn(function()
            local deadline = os.clock() + READ_SECONDS
            while not finished do
                local remaining = deadline - os.clock()
                if remaining <= 0 then
                    time_left = 0
                    refresh_close_button()
                    break
                end
                time_left = remaining
                refresh_close_button()
                task.wait(0.1)
            end
        end)
    end

    local function shutdown()
        if finished then
            return
        end
        finished = true
        for _, connection in ipairs(connections) do
            connection:Disconnect()
        end
        table.clear(connections)
        gui:Destroy()
    end

    track(read_button.MouseButton1Click:Connect(start_reading))

    track(close_button.MouseButton1Click:Connect(function()
        if not reading_started or time_left > 0 or not scrolled_bottom then
            return
        end
        shutdown()
    end))

    refresh_close_button()
end

init_rules_gate()
do
    return
end

-- ==========================================
-- LEGACY CODE BELOW — UNREACHABLE (kept for structure)
-- ==========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- Состояния и настройки
local accelMultiplier = 0.01
local brakePower = 0.05
local speedLimit = 200
local flightSpeed = 1
local flightEnabled = false
local driftMode = false
local leftBrakeActive = false
local rightBrakeActive = false
local keyAccel = Enum.KeyCode.W
local keyBrake = Enum.KeyCode.S
local keyStop = Enum.KeyCode.P
local keyFlip = Enum.KeyCode.F
local keyAlign = Enum.KeyCode.R
local activeFlyConnection, activeBrakeConnection = nil, nil
local originalCharacterParent = LocalPlayer.Character and LocalPlayer.Character.Parent
local isUnloaded = false
local driftStrength = 5
local driftConnection = nil

-- Drift V2: отдельный режим, классический дрифт остаётся без изменений.
local driftV2Mode = false
local driftV2Connection = nil
local driftV2Angle = 17       -- целевой угол бокового скольжения, градусы
local driftV2Control = 6      -- отзывчивость и помощь стабилизации, 1..10

local isCarFlipRunning = false
local antiStuckConnection = nil

local clickTpEnabled = false
local noclipEnabled = false
local playerFlyEnabled = false
local playerFlySpeed = 50
local targetPlayerName = ""

-- Переменные для спидхака игрока
local playerSpeedEnabled = false
local playerWalkSpeed = 16

-- Переменная для силы прыжка
local jumpPowerEnabled = false
local jumpPowerValue = 50
local jumpPowerConn = nil

-- Переменная для расширения зума камеры
local maxZoomEnabled = false

-- Переменная для защиты от падения
local noFallDamageEnabled = false
local noFallConn = nil

-- Визуальные переменные (Фуллбрайт, FOV, ESP)
local fullbrightEnabled = false
local fovEnabled = false
local fovValue = 70
local espEnabled = false

local clickTpConn, noclipConn, playerFlyConn, playerSpeedConn, fullbrightConn, fovConn, espConn
local optimizationConnection = nil
local inputBeganConnection, inputEndedConnection = nil, nil

-- ==========================================
-- ЛОГИКА ФУНКЦИЙ ЧИТА
-- ==========================================

local function getCarModel(instance)
    return instance:FindFirstAncestor(LocalPlayer.Name .. "'s Car")
        or (instance:FindFirstAncestor("Body") and instance:FindFirstAncestor("Body").Parent)
        or (instance:FindFirstAncestor("Misc") and instance:FindFirstAncestor("Misc").Parent)
        or instance:FindFirstAncestorWhichIsA("Model")
end

local function getVehicleSeat()
    local char = LocalPlayer.Character
    if not char then return nil end
    local hum = char:FindFirstChildWhichIsA("Humanoid")
    if not hum then return nil end
    local seat = hum.SeatPart
    return (seat and seat:IsA("VehicleSeat")) and seat or nil
end

local function alignCarToCamera()
    local seat = getVehicleSeat()
    if not seat then return end
    local car = getCarModel(seat)
    local cam = workspace.CurrentCamera
    if not car or not car:IsA("Model") then return end
    if not car.PrimaryPart then
        car.PrimaryPart = (seat.Parent == car and seat) or car:FindFirstChildWhichIsA("BasePart")
    end
    
    local cf = car:GetPrimaryPartCFrame()
    local pos = cf.Position
    local camLook = cam.CFrame.LookVector
    local flatLook = Vector3.new(camLook.X, 0, camLook.Z)
    if flatLook.Magnitude < 0.01 then 
        flatLook = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
        if flatLook.Magnitude < 0.01 then flatLook = Vector3.new(1, 0, 0) else flatLook = flatLook.Unit end
    else
        flatLook = flatLook.Unit
    end
    
    car:SetPrimaryPartCFrame(CFrame.new(pos + Vector3.new(0, 1.5, 0), pos + Vector3.new(0, 1.5, 0) + flatLook))
    seat.AssemblyLinearVelocity = seat.AssemblyLinearVelocity * Vector3.new(0.2, 1, 0.2)
    seat.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
end

fullbrightConn = RunService.Heartbeat:Connect(function()
    if fullbrightEnabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
    end
end)

fovConn = RunService.RenderStepped:Connect(function()
    if fovEnabled then
        workspace.CurrentCamera.FieldOfView = fovValue
    end
end)

local function toggleEsp(state)
    espEnabled = state
    if state then
        espConn = RunService.Heartbeat:Connect(function()
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local char = p.Character
                    local hl = char:FindFirstChild("v0xtESP")
                    
                    local teamColor = Color3.fromRGB(255, 255, 255)
                    if p.Team and p.Team.TeamColor then
                        teamColor = p.Team.TeamColor.Color
                    end

                    if not hl then
                        hl = Instance.new("Highlight")
                        hl.Name = "v0xtESP"
                        hl.Adornee = char
                        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                        hl.FillTransparency = 0.5
                        hl.Parent = char
                    end
                    
                    hl.FillColor = teamColor
                end
            end
        end)
    else
        if espConn then espConn:Disconnect(); espConn = nil end
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then
                local hl = p.Character:FindFirstChild("v0xtESP")
                if hl then hl:Destroy() end
            end
        end
    end
end

local function toggleNoFallDamage(state)
    noFallDamageEnabled = state
    if state then
        noFallConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hrp and hum then
                    if hum:GetState() == Enum.HumanoidStateType.Freefall and hrp.AssemblyLinearVelocity.Y < -40 then
                        hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, -40, hrp.AssemblyLinearVelocity.Z)
                    end
                end
            end
        end)
    else
        if noFallConn then noFallConn:Disconnect(); noFallConn = nil end
    end
end

local function toggleJumpPower(state)
    jumpPowerEnabled = state
    if state then
        jumpPowerConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum.UseJumpPower = true
                    hum.JumpPower = jumpPowerValue
                end
            end
        end)
    else
        if jumpPowerConn then jumpPowerConn:Disconnect(); jumpPowerConn = nil end
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.JumpPower = 50
            end
        end
    end
end

local function toggleMaxZoom(state)
    maxZoomEnabled = state
    if state then
        LocalPlayer.CameraMaxZoomDistance = 1000
    else
        LocalPlayer.CameraMaxZoomDistance = 400
    end
end

-- Безопасная оптимизация (не трогает персонажей игроков)
local function runOptimization()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 999999
        Lighting.Brightness = 2
        Lighting.ShadowSoftness = 0
        Lighting.Technology = Enum.Technology.Compatibility

        for _, child in pairs(Lighting:GetChildren()) do
            if child:IsA("PostEffect") or child:IsA("Sky") or child:IsA("Atmosphere") or child:IsA("Clouds") then
                child:Destroy()
            end
        end

        if workspace:FindFirstChildOfClass("Terrain") then
            local terrain = workspace.Terrain
            terrain.WaterWaveSize = 0
            terrain.WaterWaveTransparency = 1
            terrain.WaterTransparency = 0
            terrain.WaterReflectance = 0
            pcall(function() terrain.Decoration = false end)
        end

        for _, obj in pairs(workspace:GetDescendants()) do
            local isCharacterPart = false
            for _, p in pairs(Players:GetPlayers()) do
                if p.Character and obj:IsDescendantOf(p.Character) then
                    isCharacterPart = true
                    break
                end
            end

            if not isCharacterPart then
                if obj:IsA("BasePart") then
                    obj.CastShadow = false
                    obj.Material = Enum.Material.SmoothPlastic
                    obj.Reflectance = 0
                elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                    obj.Enabled = false
                    obj:Destroy()
                elseif obj:IsA("Decal") or obj:IsA("Texture") then
                    obj.Transparency = 1
                elseif obj:IsA("SpecialMesh") or obj:IsA("MeshPart") then
                    obj.TextureID = ""
                end
            end
        end

        if optimizationConnection then
            optimizationConnection:Disconnect()
            optimizationConnection = nil
        end
        optimizationConnection = workspace.DescendantAdded:Connect(function(obj)
            pcall(function()
                local isCharacterPart = false
                for _, p in pairs(Players:GetPlayers()) do
                    if p.Character and obj:IsDescendantOf(p.Character) then
                        isCharacterPart = true
                        break
                    end
                end

                if not isCharacterPart then
                    if obj:IsA("BasePart") then
                        obj.CastShadow = false
                        obj.Material = Enum.Material.SmoothPlastic
                    elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                        obj.Enabled = false
                    elseif obj:IsA("Decal") or obj:IsA("Texture") then
                        obj.Transparency = 1
                    end
                end
            end)
        end)

        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        local userGameSettings = UserSettings():GetService("UserGameSettings")
        userGameSettings.SavedQualityLevel = Enum.SavedQualityLevel.Level1
    end)
end

local mouse = LocalPlayer:GetMouse()
clickTpConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if clickTpEnabled and not gameProcessed and input.UserInputType == Enum.UserInputType.MouseButton1 then
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt) then
            local seat = getVehicleSeat()
            local hit = mouse.Hit
            if hit then
                if seat then
                    local carModel = getCarModel(seat)
                    if carModel and carModel.PrimaryPart then
                        carModel:SetPrimaryPartCFrame(hit + Vector3.new(0, 3, 0))
                    else
                        seat.CFrame = hit + Vector3.new(0, 3, 0)
                    end
                else
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        char:MoveTo(hit.Position + Vector3.new(0, 3, 0))
                    end
                end
            end
        end
    end
end)

playerSpeedConn = RunService.Heartbeat:Connect(function()
    if playerSpeedEnabled and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = playerWalkSpeed
        end
    end
end)

noclipConn = RunService.Stepped:Connect(function()
    if noclipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

local function updatePlayerFly()
    if not playerFlyEnabled then 
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
        end
        return 
    end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    
    hum.PlatformStand = true
    local cam = workspace.CurrentCamera
    local camCFrame = cam.CFrame
    local moveDir = Vector3.new()
    
    if not UserInputService:GetFocusedTextBox() then
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camCFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camCFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camCFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camCFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.E) then moveDir = moveDir + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then moveDir = moveDir - Vector3.new(0, 1, 0) end
    end
    
    if moveDir.Magnitude > 0 then hrp.AssemblyLinearVelocity = moveDir.Unit * playerFlySpeed
    else hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) end
    hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
end

local function togglePlayerFly(state)
    playerFlyEnabled = state
    if state then
        if not playerFlyConn then playerFlyConn = RunService.Heartbeat:Connect(updatePlayerFly) end
    else
        if playerFlyConn then playerFlyConn:Disconnect(); playerFlyConn = nil end
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.AssemblyLinearVelocity = Vector3.new() end
        end
    end
end

local function applySpeedLimit(part)
     if speedLimit == math.huge then return end
     local vel = part.AssemblyLinearVelocity
     local horiz = Vector3.new(vel.X, 0, vel.Z)
     if horiz.Magnitude > speedLimit then
         local limited = horiz.Unit * speedLimit
         part.AssemblyLinearVelocity = Vector3.new(limited.X, vel.Y, limited.Z)
     end
end

local function stopCarInternal()
     local seat = getVehicleSeat()
     if not seat then return end
     local car = getCarModel(seat)
     if not car or not car:IsA("Model") then return end
     if not car.PrimaryPart then
         car.PrimaryPart = (seat.Parent == car and seat) or car:FindFirstChildWhichIsA("BasePart")
     end
     local cf = car:GetPrimaryPartCFrame()
     local pos = cf.Position
     local look = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
     if look.Magnitude < 0.01 then look = Vector3.new(1, 0, 0) else look = look.Unit end
     car:SetPrimaryPartCFrame(CFrame.new(pos + Vector3.new(0, 0.5, 0), pos + Vector3.new(0, 0.5, 0) + look))
     seat.AssemblyLinearVelocity  = Vector3.new()
     seat.AssemblyAngularVelocity = Vector3.new()
end

local function vehicleFlyStep()
    if isUnloaded then return end
    local seat = getVehicleSeat()
    if not seat then
        if activeFlyConnection then activeFlyConnection:Disconnect(); activeFlyConnection = nil end
        return
    end
    if isCarFlipRunning or seat.Anchored then return end

    local currentVel = seat.AssemblyLinearVelocity
    local currentCf = seat.CFrame
    local lookVec = currentCf.LookVector
    local horizVel = Vector3.new(currentVel.X, 0, currentVel.Z)
    local forwardSpeed = horizVel:Dot(lookVec)

    if rightBrakeActive then
        if forwardSpeed > 2 then
            seat.AssemblyLinearVelocity = currentVel * Vector3.new(1 - brakePower, 1, 1 - brakePower)
        else
            seat.AssemblyLinearVelocity = Vector3.new(currentVel.X, currentVel.Y, currentVel.Z) - lookVec * (accelMultiplier * 25)
        end
    elseif leftBrakeActive then
        if forwardSpeed < -2 then
            seat.AssemblyLinearVelocity = currentVel * Vector3.new(1 - brakePower, 1, 1 - brakePower)
        else
            seat.AssemblyLinearVelocity = Vector3.new(currentVel.X, currentVel.Y, currentVel.Z) + lookVec * (accelMultiplier * 25)
        end
    else
        seat.AssemblyLinearVelocity = currentVel * Vector3.new(1 - brakePower * 0.1, 1, 1 - brakePower * 0.1)
    end
    applySpeedLimit(seat)
end

local function updateFlyConnection()
    if leftBrakeActive or rightBrakeActive then
        if not activeFlyConnection then activeFlyConnection = RunService.Heartbeat:Connect(vehicleFlyStep) end
    else
        if activeFlyConnection then activeFlyConnection:Disconnect(); activeFlyConnection = nil end
    end
end

antiStuckConnection = RunService.Heartbeat:Connect(function()
    if isUnloaded then return end
    local seat = getVehicleSeat()
    if seat then applySpeedLimit(seat) end
end)

local function vehicleFlightStep()
    if isUnloaded or not flightEnabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    local seat = getVehicleSeat()
    if not seat then
        if activeBrakeConnection then activeBrakeConnection:Disconnect(); activeBrakeConnection = nil end
        return
    end
    local car = getCarModel(seat)
    if not car or not car:IsA("Model") then return end
    char.Parent = car
    if not car.PrimaryPart then
        car.PrimaryPart = (seat.Parent == car and seat) or car:FindFirstChildWhichIsA("BasePart")
    end
    local camCf = workspace.CurrentCamera.CFrame
    local carCf = car:GetPrimaryPartCFrame()
    local moveDelta = Vector3.new(0, 0, 0)
    if not UserInputService:GetFocusedTextBox() then
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDelta = moveDelta + camCf.RightVector * flightSpeed end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDelta = moveDelta - camCf.RightVector * flightSpeed end
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDelta = moveDelta + camCf.LookVector * flightSpeed end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDelta = moveDelta - camCf.LookVector * flightSpeed end
        if UserInputService:IsKeyDown(Enum.KeyCode.E) then moveDelta = moveDelta + Vector3.new(0, 1, 0) * flightSpeed / 2 end
        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then moveDelta = moveDelta - Vector3.new(0, 1, 0) * flightSpeed / 2 end
    end
    car:SetPrimaryPartCFrame(CFrame.new(carCf.Position + moveDelta) * (carCf - carCf.Position))
    seat.AssemblyLinearVelocity  = Vector3.new()
    seat.AssemblyAngularVelocity = Vector3.new()
end

local function updateFlightToggle()
    if flightEnabled then
        if not activeBrakeConnection then activeBrakeConnection = RunService.Heartbeat:Connect(vehicleFlightStep) end
    else
        if activeBrakeConnection then activeBrakeConnection:Disconnect(); activeBrakeConnection = nil end
        local char = LocalPlayer.Character
        if char then char.Parent = originalCharacterParent or char.Parent end
    end
end

local function vehicleDriftStep()
    if isUnloaded or not driftMode then return end
    local seat = getVehicleSeat()
    if not seat then return end
    local vel = seat.AssemblyLinearVelocity
    local speed = Vector3.new(vel.X, 0, vel.Z).Magnitude
    if speed < 2 then return end
    local look = seat.CFrame.LookVector
    local angVel = seat.AssemblyAngularVelocity
    local smoothedVel = Vector3.new(vel.X, 0, vel.Z):Lerp(look * speed, math.clamp(0.003 / driftStrength, 0.0003, 0.003))
    seat.AssemblyLinearVelocity = Vector3.new(smoothedVel.X, vel.Y, smoothedVel.Z)
    local angY = angVel.Y
    local st = math.clamp(driftStrength * 0.06, 0.1, 0.5)
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then angY = math.clamp(angY + st, -4.0, 4.0)
    elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then angY = math.clamp(angY - st, -4.0, 4.0)
    else angY = angY * 0.80 end
    seat.AssemblyAngularVelocity = Vector3.new(angVel.X * 0.85, angY, angVel.Z * 0.85)
end

local function updateDriftToggle()
    if driftMode then
        if not driftConnection then
            driftConnection = RunService.Heartbeat:Connect(vehicleDriftStep)
        end
    else
        if driftConnection then
            driftConnection:Disconnect()
            driftConnection = nil
        end
    end
end

-- Drift V2: управляемый занос с плавной реакцией на руль.
-- A/D задают направление поворота; при отпускании руля скольжение постепенно гасится.
local function vehicleDriftV2Step(dt)
    if isUnloaded or not driftV2Mode then return end

    dt = math.clamp(dt or (1 / 60), 1 / 240, 1 / 20)

    local seat = getVehicleSeat()
    if not seat or seat.Anchored then return end

    local velocity = seat.AssemblyLinearVelocity
    local flatVelocity = Vector3.new(velocity.X, 0, velocity.Z)
    local speed = flatVelocity.Magnitude
    local angularVelocity = seat.AssemblyAngularVelocity

    -- На небольшой скорости не создаём искусственный занос и плавно гасим вращение.
    if speed < 7 then
        local angularDamping = math.exp(-4.5 * dt)
        seat.AssemblyAngularVelocity = Vector3.new(
            angularVelocity.X * angularDamping,
            angularVelocity.Y * angularDamping,
            angularVelocity.Z * angularDamping
        )
        return
    end

    local steer = 0
    if not UserInputService:GetFocusedTextBox() then
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then steer = steer + 1 end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then steer = steer - 1 end
    end

    local cf = seat.CFrame
    local forward = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
    local right = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z)
    if forward.Magnitude < 0.001 or right.Magnitude < 0.001 then return end
    forward = forward.Unit
    right = right.Unit

    local forwardSpeed = flatVelocity:Dot(forward)
    local lateralSpeed = flatVelocity:Dot(right)
    local control = math.clamp(driftV2Control, 1, 10) / 10
    local speedFactor = math.clamp((speed - 7) / 28, 0, 1)

    -- Целевое боковое скольжение. Угол ограничивает занос, а плавный отклик
    -- не позволяет скорости резко перескакивать вбок при нажатии A/D.
    local angle = math.rad(math.clamp(driftV2Angle, 5, 35))
    local targetLateralSpeed = steer * speed * math.sin(angle) * speedFactor
    local lateralResponse = (steer == 0) and (1.4 + control * 3.2) or (2.0 + control * 4.8)
    local lateralAlpha = 1 - math.exp(-lateralResponse * dt)
    local newLateralSpeed = lateralSpeed + (targetLateralSpeed - lateralSpeed) * lateralAlpha

    -- Не даём боковой составляющей превысить выбранный угол заноса.
    local maxLateralSpeed = speed * math.sin(math.rad(math.clamp(driftV2Angle + 8, 8, 43)))
    newLateralSpeed = math.clamp(newLateralSpeed, -maxLateralSpeed, maxLateralSpeed)

    -- Сохраняем общую горизонтальную скорость, меняя её направление, а не добавляя разгон.
    local forwardSign = (forwardSpeed >= 0) and 1 or -1
    local newForwardSpeed = forwardSign * math.sqrt(math.max(speed * speed - newLateralSpeed * newLateralSpeed, 0))
    local newFlatVelocity = forward * newForwardSpeed + right * newLateralSpeed
    seat.AssemblyLinearVelocity = Vector3.new(newFlatVelocity.X, velocity.Y, newFlatVelocity.Z)

    -- Поворот кузова следует за рулём с ограничением угловой скорости.
    -- Контрруление (нажатие противоположной A/D) помогает быстро поймать машину.
    local maxYawRate = 0.35 + 1.75 * speedFactor
    local targetYawRate = steer * maxYawRate
    local yawResponse = 2.0 + control * 5.5
    local yawAlpha = 1 - math.exp(-yawResponse * dt)
    local newYawRate = angularVelocity.Y + (targetYawRate - angularVelocity.Y) * yawAlpha
    newYawRate = math.clamp(newYawRate, -maxYawRate * 1.15, maxYawRate * 1.15)

    local bodyDamping = math.exp(-4.0 * dt)
    seat.AssemblyAngularVelocity = Vector3.new(
        angularVelocity.X * bodyDamping,
        newYawRate,
        angularVelocity.Z * bodyDamping
    )
end

local function updateDriftV2Toggle()
    if driftV2Mode then
        if not driftV2Connection then
            driftV2Connection = RunService.Heartbeat:Connect(vehicleDriftV2Step)
        end
    else
        if driftV2Connection then
            driftV2Connection:Disconnect()
            driftV2Connection = nil
        end
    end
end

-- ==========================================
-- ПОСТРОЕНИЕ ИНТЕРФЕЙСА
-- ==========================================
local window = Rayfield:CreateWindow({
    Name = "Kemerovo RP",
    LoadingTitle = "Kemerovo RP Menu",
    LoadingSubtitle = "by v0xt",
    ConfigurationSaving = { Enabled = false },
    KeySystem = false,
})

local speedTab = window:CreateTab("Скорость", "gauge")
local flightTab = window:CreateTab("Полет", "plane")
local miscTab = window:CreateTab("Разное", "wrench")
local playerTab = window:CreateTab("Игрок", "user")
local tpTab = window:CreateTab("Телепорт", "map-pin")
local visTab = window:CreateTab("Визуал", "eye")

speedTab:CreateSection("Управление скоростью")
speedTab:CreateSlider({ Name = "Ускорение", Range = {0, 50}, Increment = 1, CurrentValue = accelMultiplier * 1000, Flag = "Sl1", Callback = function(v) accelMultiplier = v / 1000 end })
speedTab:CreateSlider({ Name = "Сила тормоза", Range = {0, 300}, Increment = 1, CurrentValue = brakePower * 1000, Flag = "Sl2", Callback = function(v) brakePower = v / 1000 end })
speedTab:CreateSlider({ Name = "Лимит скорости (0 = без лимита)", Range = {0, 1000}, Increment = 1, CurrentValue = (speedLimit == math.huge) and 0 or speedLimit, Flag = "Sl3", Callback = function(v) speedLimit = (v == 0) and math.huge or v end })

speedTab:CreateSection("Кнопки управления")
speedTab:CreateKeybind({ Name = "Газ (удерживать)", CurrentKeybind = keyAccel.Name, HoldToInteract = false, Flag = "Kb1", Callback = function(v) if typeof(v) == "string" then keyAccel = Enum.KeyCode[v] or keyAccel end end })
speedTab:CreateKeybind({ Name = "Тормоз (удерживать)", CurrentKeybind = keyBrake.Name, HoldToInteract = false, Flag = "Kb2", Callback = function(v) if typeof(v) == "string" then keyBrake = Enum.KeyCode[v] or keyBrake end end })
speedTab:CreateKeybind({ Name = "Остановить авто", CurrentKeybind = keyStop.Name, HoldToInteract = false, Flag = "Kb3", Callback = function(v) if typeof(v) == "string" then keyStop = Enum.KeyCode[v] or keyStop end end })
speedTab:CreateKeybind({ Name = "Перевернуть авто", CurrentKeybind = keyFlip.Name, HoldToInteract = false, Flag = "Kb4", Callback = function(v) if typeof(v) == "string" then keyFlip = Enum.KeyCode[v] or keyFlip end end })
speedTab:CreateKeybind({ Name = "Выровнять авто по камере", CurrentKeybind = keyAlign.Name, HoldToInteract = false, Flag = "Kb5", Callback = function(v) if typeof(v) == "string" then keyAlign = Enum.KeyCode[v] or keyAlign end end })
speedTab:CreateButton({ Name = "Развернуть/Выровнять авто", Callback = function() alignCarToCamera() end })

flightTab:CreateSection("Управление полетом")
flightTab:CreateToggle({ Name = "Включить полет", CurrentValue = flightEnabled, Flag = "Tg1", Callback = function(v) flightEnabled = v; updateFlightToggle() end })
flightTab:CreateSlider({ Name = "Скорость полета", Range = {0, 800}, Increment = 1, CurrentValue = flightSpeed * 100, Flag = "Sl4", Callback = function(v) flightSpeed = v / 100 end })
flightTab:CreateLabel("| Q = вниз | E = вверх |")

miscTab:CreateSection("Дрифт и Мир")
local classicDriftToggleControl
local driftV2ToggleControl

classicDriftToggleControl = miscTab:CreateToggle({
    Name = "Режим Дрифта",
    CurrentValue = driftMode,
    Flag = "Tg2",
    Callback = function(v)
        if v and driftV2Mode and driftV2ToggleControl then
            driftV2ToggleControl:Set(false)
        end
        driftMode = v
        updateDriftToggle()
    end
})
miscTab:CreateSlider({ Name = "Сила Дрифта", Range = {1, 10}, Increment = 1, CurrentValue = driftStrength, Flag = "Sl5", Callback = function(v) driftStrength = v end })

driftV2ToggleControl = miscTab:CreateToggle({
    Name = "Дрифт V2 (управляемый занос)",
    CurrentValue = driftV2Mode,
    Flag = "TgDriftV2",
    Callback = function(v)
        if v and driftMode and classicDriftToggleControl then
            classicDriftToggleControl:Set(false)
        end
        driftV2Mode = v
        updateDriftV2Toggle()
    end
})
miscTab:CreateSlider({ Name = "V2: Угол заноса", Range = {5, 35}, Increment = 1, CurrentValue = driftV2Angle, Flag = "SlDriftV2Angle", Callback = function(v) driftV2Angle = v end })
miscTab:CreateSlider({ Name = "V2: Помощь управления", Range = {1, 10}, Increment = 1, CurrentValue = driftV2Control, Flag = "SlDriftV2Control", Callback = function(v) driftV2Control = v end })
miscTab:CreateLabel("V2: A/D — руль | противоположное нажатие — контрруление")

miscTab:CreateSection("Выгрузка чита")
miscTab:CreateButton({ Name = "Выгрузить чит", Callback = function()
    isUnloaded = true
    flightEnabled = false; driftMode = false; driftV2Mode = false; playerFlyEnabled = false; noclipEnabled = false; clickTpEnabled = false; playerSpeedEnabled = false; fullbrightEnabled = false; fovEnabled = false; espEnabled = false; noFallDamageEnabled = false; jumpPowerEnabled = false; maxZoomEnabled = false
    if antiStuckConnection then antiStuckConnection:Disconnect(); antiStuckConnection = nil end
    if activeFlyConnection then activeFlyConnection:Disconnect(); activeFlyConnection = nil end
    if activeBrakeConnection then activeBrakeConnection:Disconnect(); activeBrakeConnection = nil end
    if driftConnection then driftConnection:Disconnect(); driftConnection = nil end
    if driftV2Connection then driftV2Connection:Disconnect(); driftV2Connection = nil end
    if clickTpConn then clickTpConn:Disconnect(); clickTpConn = nil end
    if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
    if playerFlyConn then playerFlyConn:Disconnect(); playerFlyConn = nil end
    if playerSpeedConn then playerSpeedConn:Disconnect(); playerSpeedConn = nil end
    if fullbrightConn then fullbrightConn:Disconnect(); fullbrightConn = nil end
    if fovConn then fovConn:Disconnect(); fovConn = nil end
    if espConn then espConn:Disconnect(); espConn = nil end
    if noFallConn then noFallConn:Disconnect(); noFallConn = nil end
    if jumpPowerConn then jumpPowerConn:Disconnect(); jumpPowerConn = nil end
    if optimizationConnection then optimizationConnection:Disconnect(); optimizationConnection = nil end
    if inputBeganConnection then inputBeganConnection:Disconnect(); inputBeganConnection = nil end
    if inputEndedConnection then inputEndedConnection:Disconnect(); inputEndedConnection = nil end
    workspace.CurrentCamera.FieldOfView = 70

    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local hl = p.Character:FindFirstChild("v0xtESP")
            if hl then hl:Destroy() end
        end
    end

    local char = LocalPlayer.Character
    if char then 
        char.Parent = originalCharacterParent or char.Parent 
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false; hum.WalkSpeed = 16; hum.JumpPower = 50 end
    end
    Rayfield:Destroy()
end})

playerTab:CreateSection("Спидхак и Прыжок")
playerTab:CreateToggle({ Name = "Включить Спидхак", CurrentValue = playerSpeedEnabled, Flag = "TgSpeed", Callback = function(v) playerSpeedEnabled = v end })
playerTab:CreateSlider({ Name = "Скорость игрока", Range = {16, 300}, Increment = 1, CurrentValue = playerWalkSpeed, Flag = "SlPlayerSpeed", Callback = function(v) playerWalkSpeed = v end })
playerTab:CreateToggle({ Name = "Кастомная сила прыжка", CurrentValue = jumpPowerEnabled, Flag = "TgJumpPower", Callback = function(v) toggleJumpPower(v) end })
playerTab:CreateSlider({ Name = "Высота прыжка", Range = {50, 300}, Increment = 5, CurrentValue = jumpPowerValue, Flag = "SlJumpPower", Callback = function(v) jumpPowerValue = v end })

playerTab:CreateSection("Полет Игрока")
playerTab:CreateToggle({ Name = "Полет игрока включен", CurrentValue = playerFlyEnabled, Flag = "Tg3", Callback = function(v) togglePlayerFly(v) end })
playerTab:CreateSlider({ Name = "Скорость полета игрока", Range = {10, 300}, Increment = 5, CurrentValue = playerFlySpeed, Flag = "Sl6", Callback = function(v) playerFlySpeed = v end })

playerTab:CreateSection("РП Функции и Защита")
playerTab:CreateToggle({ Name = "Защита от падения (No Fall Damage)", CurrentValue = noFallDamageEnabled, Flag = "TgNoFall", Callback = function(v) toggleNoFallDamage(v) end })
playerTab:CreateToggle({ Name = "Ноуклип (Игрок)", CurrentValue = noclipEnabled, Flag = "Tg4", Callback = function(v) noclipEnabled = v end })
playerTab:CreateToggle({ Name = "Клик ТП (Alt + ЛКМ)", CurrentValue = clickTpEnabled, Flag = "Tg6", Callback = function(v) clickTpEnabled = v end })
playerTab:CreateToggle({ Name = "Разблокировать дальний зум камеры", CurrentValue = maxZoomEnabled, Flag = "TgZoom", Callback = function(v) toggleMaxZoom(v) end })

tpTab:CreateSection("Телепорт к игроку (Вся Карта / В Авто)")
local playerList = {}
for _, p in pairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then table.insert(playerList, p.Name) end
end
if #playerList == 0 then table.insert(playerList, "None") end

local playerDropdown = tpTab:CreateDropdown({ Name = "Выберите игрока", Options = playerList, CurrentOption = playerList[1], Flag = "Dd1", Callback = function(opt) targetPlayerName = opt end })
tpTab:CreateButton({ Name = "Обновить список", Callback = function()
    local newList = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(newList, p.Name) end
    end
    if #newList == 0 then table.insert(newList, "None") end
    playerDropdown:Refresh(newList)
end})
tpTab:CreateButton({ Name = "Телепортироваться", Callback = function()
    local targetPlayer = Players:FindFirstChild(targetPlayerName)
    if targetPlayer and targetPlayer.Character then
        local targetHRP = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if targetHRP then
            pcall(function() LocalPlayer:RequestStreamAroundAsync(targetHRP.Position) end)
            task.wait(0.2)
            local seat = getVehicleSeat()
            if seat then
                local carModel = getCarModel(seat)
                if carModel and carModel.PrimaryPart then
                    carModel:SetPrimaryPartCFrame(targetHRP.CFrame + Vector3.new(0, 5, 0))
                else
                    seat.CFrame = targetHRP.CFrame + Vector3.new(0, 5, 0)
                end
            else
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    char:SetPrimaryPartCFrame(targetHRP.CFrame + Vector3.new(0, 3, 0))
                end
            end
        end
    end
end})


-- ==========================================
-- TELEPORT V3
-- ==========================================

tpTab:CreateSection("TELEPORT V3")

local playerList = getTeleportTarget and {} or {}

local function refreshTeleportPlayers()
    local list = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(list, player.Name)
        end
    end

    table.sort(list)
    return list
end

playerList = refreshTeleportPlayers()
targetPlayerName = playerList[1] or ""

local playerDropdown = tpTab:CreateDropdown({
    Name = "Выберите игрока",
    Options = playerList,
    CurrentOption = targetPlayerName,
    Flag = "Dd1",
    Callback = function(option)
        if typeof(option) == "table" then
            targetPlayerName = option[1] or ""
        else
            targetPlayerName = option or ""
        end
    end
})

-- Получение выбранного игрока
local function getV3Target()
    local target = Players:FindFirstChild(targetPlayerName)

    if not target or target == LocalPlayer then
        warn("[TP V3] Выберите игрока!")
        return nil
    end

    local character = target.Character
    if not character then
        warn("[TP V3] Персонаж не загружен!")
        return nil
    end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    local hum = character:FindFirstChildOfClass("Humanoid")

    if not hrp or not hum then
        warn("[TP V3] Не удалось найти персонажа!")
        return nil
    end

    return target, character, hrp, hum
end

-- Поиск автомобиля по сиденью
local function getV3CarFromSeat(seat)
    if not seat then return nil end

    local model = seat:FindFirstAncestorWhichIsA("Model")

    while model do
        if model:FindFirstChildWhichIsA("VehicleSeat", true) then
            return model
        end

        model = model.Parent
        if model and not model:IsA("Model") then
            return nil
        end
    end

    return nil
end

-- Обновление списка
tpTab:CreateButton({
    Name = "Обновить игроков",
    Callback = function()
        playerList = refreshTeleportPlayers()
        targetPlayerName = playerList[1] or ""

        playerDropdown:Refresh(playerList)

        print("[TP V3] Список обновлён")
    end
})

-- ==========================================
-- MODE 1: TELEPORT ON FOOT
-- ==========================================

tpTab:CreateButton({
    Name = "1. ТП пешком к игроку",
    Callback = function()
        local target, character, targetHRP = getV3Target()
        if not targetHRP then return end

        local myChar = LocalPlayer.Character
        if not myChar then return end

        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end

        pcall(function()
            LocalPlayer:RequestStreamAroundAsync(targetHRP.Position)
        end)

        task.wait(0.3)

        myChar:PivotTo(
            targetHRP.CFrame * CFrame.new(0, 0, -5)
        )

        myHRP.AssemblyLinearVelocity = Vector3.zero
        myHRP.AssemblyAngularVelocity = Vector3.zero

        print("[TP V3] ТП пешком")
    end
})

-- ==========================================
-- MODE 2: TELEPORT WITH OWN CAR
-- ==========================================

tpTab:CreateButton({
    Name = "2. ТП своей машиной",
    Callback = function()
        local target, character, targetHRP = getV3Target()
        if not targetHRP then return end

        local seat = getVehicleSeat()

        if not seat then
            warn("[TP V3] Сначала сядь в свою машину!")
            return
        end

        local car = getCarModel(seat)

        if not car or not car:IsA("Model") then
            warn("[TP V3] Машина не найдена!")
            return
        end

        pcall(function()
            LocalPlayer:RequestStreamAroundAsync(targetHRP.Position)
        end)

        task.wait(0.3)

        car:PivotTo(
            targetHRP.CFrame * CFrame.new(0, 0, -10)
        )

        for _, part in ipairs(car:GetDescendants()) do
            if part:IsA("BasePart") then
                part.AssemblyLinearVelocity = Vector3.zero
                part.AssemblyAngularVelocity = Vector3.zero
            end
        end

        print("[TP V3] Машина перемещена")
    end
})

-- ==========================================
-- MODE 3: PASSENGER TELEPORT
-- ==========================================

tpTab:CreateButton({
    Name = "3. ТП на пассажирское место",
    Callback = function()
        local target, character, targetHRP, targetHum =
            getV3Target()

        if not targetHum then return end

        local targetSeat = targetHum.SeatPart

        if not targetSeat then
            warn("[TP V3] Игрок не сидит в машине!")
            return
        end

        local targetCar = getV3CarFromSeat(targetSeat)

        if not targetCar then
            warn("[TP V3] Машина игрока не найдена!")
            return
        end

        -- Ищем свободное пассажирское место
        local freeSeat = nil

        for _, obj in ipairs(targetCar:GetDescendants()) do
            if obj:IsA("Seat") or obj:IsA("VehicleSeat") then
                if obj.Occupant == nil and obj ~= targetSeat then
                    if obj:IsA("Seat") then
                        freeSeat = obj
                        break
                    elseif not freeSeat then
                        freeSeat = obj
                    end
                end
            end
        end

        if not freeSeat then
            warn("[TP V3] Нет свободных мест!")
            return
        end

        local myChar = LocalPlayer.Character
        if not myChar then return end

        local myHum = myChar:FindFirstChildOfClass("Humanoid")
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")

        if not myHum or not myHRP then return end

        pcall(function()
            LocalPlayer:RequestStreamAroundAsync(
                freeSeat.Position
            )
        end)

        task.wait(0.3)

        myChar:PivotTo(
            freeSeat.CFrame * CFrame.new(0, 2, 0)
        )

        task.wait(0.2)

        freeSeat:Sit(myHum)

        print("[TP V3] Попытка посадки в машину игрока")
    end
})

tpTab:CreateSection("TELEPORT V3 INFO")

tpTab:CreateLabel("1 — Телепорт пешком")
tpTab:CreateLabel("2 — Телепорт своей машиной")
tpTab:CreateLabel("3 — Посадка в машину игрока")
tpTab:CreateLabel("Для режима 3 игрок должен быть в машине")


visTab:CreateSection("Подсветка игроков (ESP)")
visTab:CreateToggle({ Name = "ESP (Подсветка по цветам команд)", CurrentValue = espEnabled, Flag = "TgESP", Callback = function(v) toggleEsp(v) end })

visTab:CreateSection("Освещение и Очистка")
visTab:CreateToggle({ Name = "Фуллбрайт (Всегда светло)", CurrentValue = fullbrightEnabled, Flag = "TgFullbright", Callback = function(v) fullbrightEnabled = v end })
visTab:CreateToggle({ Name = "Кастомный FOV (Угол обзора)", CurrentValue = fovEnabled, Flag = "TgFOV", Callback = function(v) 
    fovEnabled = v 
    if not v then workspace.CurrentCamera.FieldOfView = 70 end
end })
visTab:CreateSlider({ Name = "Значение FOV", Range = {50, 120}, Increment = 1, CurrentValue = 70, Flag = "SlFOV", Callback = function(v) fovValue = v end })

visTab:CreateSection("Оптимизация (FPS Boost)")
visTab:CreateButton({ Name = "Включить Оптимизацию (FPS Boost)", Callback = function() runOptimization() end })

inputBeganConnection = UserInputService.InputBegan:Connect(function(input, gp)
    if isUnloaded or gp then return end
    if input.KeyCode == keyAccel then leftBrakeActive = true; updateFlyConnection() end
    if input.KeyCode == keyBrake then rightBrakeActive = true; updateFlyConnection() end
    if input.KeyCode == keyStop then stopCarInternal() end
    if input.KeyCode == keyAlign then alignCarToCamera() end
    if input.KeyCode == keyFlip then
        local seat = getVehicleSeat()
        if seat and not isCarFlipRunning then
            isCarFlipRunning = true
            local car = getCarModel(seat)
            if car and car:IsA("Model") then
                if not car.PrimaryPart then car.PrimaryPart = seat end
                local cf = car:GetPrimaryPartCFrame()
                car:SetPrimaryPartCFrame(CFrame.new(cf.Position + Vector3.new(0, 4, 0)) * CFrame.Angles(0, math.rad(cf.Rotation.Y), 0))
            else
                seat.CFrame = seat.CFrame + Vector3.new(0, 4, 0)
            end
            task.wait(0.3)
            isCarFlipRunning = false
        end
    end
end)

inputEndedConnection = UserInputService.InputEnded:Connect(function(input)
    if isUnloaded then return end
    if input.KeyCode == keyAccel then leftBrakeActive = false; updateFlyConnection() end
    if input.KeyCode == keyBrake then rightBrakeActive = false; updateFlyConnection() end
end)
