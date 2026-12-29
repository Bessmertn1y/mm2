-- CHILE PROJECT • Murder Mystery 2 • Русская версия
-- По предупреждению автора, почти весь исходный скрипт создан с помощью ИИ. Возможны ошибки.
-- Автор исходного скрипта и интерфейса — Fleece.

-- Вход CHILE PROJECT. В локальном файле хранится только отметка об успешном входе.
do
    local ACCESS_KEY = "CHILE-MM2-2027-1"
    local SAVE_PATH = "CHILE_PROJECT_MM2_access.txt"
    local STAMP = "CHILE_PROJECT/MM2/2027/v1"
    local SESSION = "ChileProjectMM2Access2027"
    local GUI_NAME = "ChileProjectMM2Login"

    local function remembered()
        if type(readfile) ~= "function" then return false end
        local ok, value = pcall(readfile, SAVE_PATH)
        return ok and value == STAMP
    end

    local function requestAccess()
        local player = game:GetService("Players").LocalPlayer
        local host = player and player:WaitForChild("PlayerGui", 10)
        if not host or host:FindFirstChild(GUI_NAME) then return false end
        if host:GetAttribute(SESSION) == STAMP or remembered() then return true end

        local canSave = type(readfile) == "function" and type(writefile) == "function"
        local inputService = game:GetService("UserInputService")
        local rgb, xy, box = Color3.fromRGB, UDim2.fromOffset, UDim2.new
        local ink, muted, mint = rgb(238,245,255), rgb(174,196,222), rgb(93,236,207)
        local sky, edge, danger = rgb(106,195,255), rgb(59,82,110), rgb(255,145,152)
        local left, center = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center
        local regular, bold = Enum.Font.SourceSans, Enum.Font.SourceSansBold

        local function make(class, parent, props, radius)
            local node = Instance.new(class)
            if node:IsA("GuiObject") then node.BorderSizePixel = 0 end
            for k, v in pairs(props) do node[k] = v end
            if radius then
                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, radius)
                corner.Parent = node
            end
            node.Parent = parent
            return node
        end
        local function border(parent, color, thickness)
            return make("UIStroke", parent, {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = color, Thickness = thickness or 1,
            })
        end
        local function blend(parent, a, b, angle)
            make("UIGradient", parent, {Color = ColorSequence.new(a, b), Rotation = angle or 0})
        end
        local function label(parent, value, size, color, font, alignment)
            local node = make("TextLabel", parent, {
                BackgroundTransparency = 1, Text = value, Font = font or regular,
                TextColor3 = color, TextXAlignment = alignment or left, TextSize = size,
                TextScaled = true, Size = UDim2.fromScale(1,1),
            })
            make("UITextSizeConstraint", node, {MinTextSize = 11, MaxTextSize = size})
            return node
        end
        local function button(parent, name, color, radius)
            return make("TextButton", parent, {
                Name = name, Text = "", AutoButtonColor = false, BackgroundColor3 = color,
            }, radius)
        end
        local function line(parent, x, y, length, angle, color, thickness)
            return make("Frame", parent, {
                AnchorPoint = Vector2.new(0.5,0.5), Position = xy(x,y),
                Size = xy(length,thickness or 2), Rotation = angle, BackgroundColor3 = color,
            }, 5)
        end

        local gui = make("ScreenGui", nil, {
            Name = GUI_NAME, DisplayOrder = 80, ResetOnSpawn = false, AutoLocalize = false,
            IgnoreGuiInset = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        local shade = button(gui, "Backdrop", rgb(3,9,18))
        shade.Size, shade.BackgroundTransparency, shade.Modal = UDim2.fromScale(1,1), 0.36, true
        local card = make("Frame", gui, {
            Name = "LoginCard", AnchorPoint = Vector2.new(0.5,0.5), ZIndex = 2,
            BackgroundColor3 = rgb(12,19,32), Active = true,
        }, 20)
        local scale = make("UIScale", card, {Scale = 1})
        blend(border(card, rgb(255,255,255)), rgb(70,150,160), rgb(65,80,114), 55)
        local logo = make("Frame", card, {Size = xy(34,34), BackgroundColor3 = rgb(255,255,255)}, 11)
        blend(logo, rgb(39,91,102), rgb(21,48,64), 70)
        border(logo, rgb(70,139,151))
        line(logo,13,19,21,-68,mint,5)
        line(logo,22,15,21,-68,sky,5)
        local brand = label(card,"CHILE PROJECT",18,ink,Enum.Font.BuilderSansExtraBold)
        local badge = make("Frame", card, {Size = xy(46,22), BackgroundColor3 = rgb(23,62,75)}, 7)
        label(badge,"MM2",14,mint,bold,center)
        local close = button(card,"Close",rgb(24,36,55),11)
        close.Size = xy(36,36)
        line(close,18,18,15,45,muted)
        line(close,18,18,15,-45,muted)
        local rule = make("Frame", card, {Size = box(1,0,0,1), BackgroundColor3 = rgb(255,255,255)})
        blend(rule,rgb(39,93,104),rgb(37,51,75))
        local title = label(card,"Вход по ключу",28,ink,bold)
        local hint = label(card,canSave and "Вход сохранится на этом устройстве."
            or "Вход сохранится до конца сеанса.",17,muted)

        local field = make("Frame", card, {BackgroundColor3 = rgb(17,28,46)}, 12)
        local outline = border(field,edge)
        local keyIcon = make("Frame", field, {
            BackgroundTransparency = 1, Position = box(0,12,0.5,-12), Size = xy(24,24),
        })
        border(make("Frame", keyIcon, {
            Position = xy(12,2), Size = xy(10,10), BackgroundTransparency = 1,
        }, 6), mint, 2)
        line(keyIcon,8,16,16,-45,mint)
        line(keyIcon,4,21,5,45,mint)
        line(keyIcon,7,18,5,45,mint)
        local input = make("TextBox", field, {
            Name = "Key", Text = "", ClearTextOnFocus = false, MultiLine = false,
            PlaceholderText = "Введите ключ", PlaceholderColor3 = rgb(143,167,196),
            BackgroundTransparency = 1, Font = Enum.Font.SourceSansSemibold,
            TextColor3 = ink, TextSize = 18, TextXAlignment = left,
            Position = xy(45,0), Size = box(1,-91,1,0), RichText = false,
        })
        local mask = label(input,"",18,ink,regular)
        local reveal = button(field,"Reveal",rgb(17,28,46))
        reveal.Size, reveal.Position, reveal.BackgroundTransparency = xy(44,44), box(1,-45,0.5,-22), 1
        local eye = make("Frame", reveal, {BackgroundTransparency = 1, Position = xy(10,10), Size = xy(24,24)})
        for _, seg in ipairs({{5,8,9,-45},{12,5,9,0},{19,8,9,45},{5,16,9,45},{12,19,9,0},{19,16,9,-45}}) do
            line(eye,seg[1],seg[2],seg[3],seg[4],muted,1.6)
        end
        make("Frame",eye,{Position = xy(9,9),Size = xy(6,6),BackgroundColor3 = muted},3)
        local slash = line(eye,12,12,27,45,muted)
        local status = label(card,"",16,danger,Enum.Font.SourceSansSemibold)
        local enter = button(card,"SignIn",rgb(255,255,255),12)
        blend(enter,mint,rgb(119,212,246),7)
        local caption = label(enter,"Войти",19,rgb(8,30,41),bold,center)

        -- Размеры берём из доступной области, чтобы клавиатура не перекрывала поле.
        local function arrange()
            local area = shade.AbsoluteSize
            if area.X < 1 or area.Y < 1 then return end
            local keyboard = inputService.OnScreenKeyboardVisible and inputService.OnScreenKeyboardSize.Y or 0
            local height = math.max(1, area.Y - keyboard)
            local w = math.clamp(area.X - 24, 284, 436)
            local short, mini = height < 342, height < 265
            local h = mini and 182 or (short and 248 or 318)
            local pad = (w < 360 or short) and 16 or 24
            local mid = short and 28 or 36
            local inner = w - pad * 2
            scale.Scale = math.clamp(math.min((area.X - 16) / w, (height - 12) / h), 0.1, 1)
            card.Size, card.Position = xy(w,h), box(0.5,0,0,math.floor(height/2))
            logo.Visible, brand.Visible, rule.Visible = not mini, not mini, not mini
            badge.Visible, hint.Visible = not mini and w >= 340, not mini
            logo.Position = xy(pad,mid-17)
            brand.Position, brand.Size = xy(pad+45,mid-13), xy(144,26)
            badge.Position = xy(pad+197,mid-11)
            close.Position = xy(w-pad-36,mid-18)
            rule.Position = xy(0,mid*2)
            title.Position = xy(pad,mini and 11 or (short and 60 or 84))
            title.Size = xy(mini and inner-44 or inner,short and 30 or 35)
            hint.Position, hint.Size = xy(pad,short and 88 or 120), xy(inner,22)
            local fy = mini and 53 or (short and 118 or 158)
            local fh = short and 44 or 50
            field.Position, field.Size = xy(pad,fy), xy(inner,fh)
            status.Position, status.Size = xy(pad,fy+fh+1), xy(inner,short and 22 or 29)
            enter.Position, enter.Size = xy(pad,h-(short and 60 or 76)), xy(inner,short and 44 or 52)
        end

        local signal = Instance.new("BindableEvent")
        local result, busy, shown, focused = nil, false, false, false
        local function finish(ok)
            if result ~= nil then return end
            result = ok
            signal:Fire()
        end
        local function paintInput()
            local hide = not shown and input.Text ~= ""
            input.TextTransparency = hide and 1 or 0
            mask.Visible, slash.Visible = hide, not shown
            if hide then
                local n = utf8.len(input.Text) or #input.Text
                mask.Text = string.rep("•", math.min(n,24))
            else
                mask.Text = ""
            end
        end
        local function submit()
            if busy or result ~= nil then return end
            local value = input.Text:match("^%s*(.-)%s*$")
            if value ~= ACCESS_KEY then
                status.Text = value == "" and "Сначала введите ключ." or "Неверный ключ. Попробуйте ещё раз."
                outline.Color = danger
                return
            end
            busy = true
            input.TextEditable = false
            input.PlaceholderText, input.PlaceholderColor3 = "Ключ принят", mint
            input.Text = ""
            reveal.Visible = false
            caption.Text = "Открываем меню…"
            local saved = canSave and pcall(writefile, SAVE_PATH, STAMP) and remembered()
            if result ~= nil then return end
            if not saved then host:SetAttribute(SESSION, STAMP) end
            outline.Color, status.TextColor3 = mint, mint
            status.Text = saved and "" or "Вход сохранён только до конца сеанса."
            hint.Text = saved and "Вход сохранён на этом устройстве." or "Запись на устройство недоступна."
            task.delay(saved and 0.35 or 1.6, function() finish(true) end)
        end

        input:GetPropertyChangedSignal("Text"):Connect(function()
            paintInput()
            if busy then return end
            status.Text = ""
            outline.Color = focused and mint or edge
        end)
        input.Focused:Connect(function()
            focused = true
            if status.Text == "" then outline.Color = mint end
        end)
        input.FocusLost:Connect(function(pressedEnter)
            focused = false
            if status.Text == "" then outline.Color = edge end
            if pressedEnter then submit() end
        end)
        input.ReturnPressedFromOnScreenKeyboard:Connect(submit)
        reveal.Activated:Connect(function()
            if busy then return end
            shown = not shown
            paintInput()
        end)
        enter.Activated:Connect(submit)
        enter.MouseEnter:Connect(function() enter.BackgroundColor3 = rgb(231,247,255) end)
        enter.MouseLeave:Connect(function() enter.BackgroundColor3 = rgb(255,255,255) end)
        close.Activated:Connect(function() finish(false) end)
        gui.Destroying:Connect(function() finish(false) end)
        shade:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange)
        local sizeChanged = inputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(arrange)
        local visibleChanged = inputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(arrange)
        gui.Parent = host
        arrange()
        paintInput()
        if result == nil then signal.Event:Wait() end
        sizeChanged:Disconnect()
        visibleChanged:Disconnect()
        signal:Destroy()
        gui:Destroy()
        return result == true
    end

    if not requestAccess() then return end
end

local MONOUI_SOURCE = [==[
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local RunService       = game:GetService("RunService")
local Players          = game:GetService("Players")
local GuiService       = game:GetService("GuiService")

if getgenv and getgenv().MONOUI_CLEANUP then pcall(getgenv().MONOUI_CLEANUP) end
local CONNS = {}
local function keep(c) table.insert(CONNS, c) return c end

local function sig(s)
    return { Connect = function(_, fn) return keep(s:Connect(fn)) end }
end
if getgenv then
    getgenv().MONOUI_CLEANUP = function()
        for _, c in ipairs(CONNS) do pcall(function() c:Disconnect() end) end
        table.clear(CONNS)
    end
end

local T = {
    root       = Color3.fromRGB(12, 19, 32),
    panel      = Color3.fromRGB(24, 36, 55),
    panelHover = Color3.fromRGB(32, 50, 73),
    selected   = Color3.fromRGB(23, 62, 75),
    inset      = Color3.fromRGB(17, 28, 46),
    stroke     = Color3.fromRGB(59, 82, 110),
    strokeSoft = Color3.fromRGB(44, 63, 87),
    text       = Color3.fromRGB(238, 245, 255),
    sub        = Color3.fromRGB(210, 224, 242),
    dim        = Color3.fromRGB(174, 196, 222),
    faint      = Color3.fromRGB(142, 167, 196),
    descText   = Color3.fromRGB(176, 197, 220),
    star       = Color3.fromRGB(93, 236, 207),
    mint       = Color3.fromRGB(93, 236, 207),
    blue       = Color3.fromRGB(106, 195, 255),
    dark       = Color3.fromRGB(8, 30, 41),
    onTrack    = Color3.fromRGB(93, 236, 207),
    onKnob     = Color3.fromRGB(8, 30, 41),
    offTrack   = Color3.fromRGB(69, 95, 128),
    offKnob    = Color3.fromRGB(231, 241, 255),
}

local FAMILIES = {
    ["Builder Sans"] = { Enum.Font.BuilderSans, Enum.Font.BuilderSansMedium, Enum.Font.BuilderSansBold },
    ["Gotham"]       = { Enum.Font.Gotham,      Enum.Font.GothamMedium,      Enum.Font.GothamBold },
    ["Source Sans"]  = { Enum.Font.SourceSans,  Enum.Font.SourceSansSemibold, Enum.Font.SourceSansBold },
    ["Ubuntu"]       = { Enum.Font.Ubuntu,      Enum.Font.Ubuntu,            Enum.Font.Ubuntu },
}
local FAMILY_ORDER = { "Source Sans", "Builder Sans", "Gotham", "Ubuntu" }
local FONT_REG, FONT, FONT_BOLD = table.unpack(FAMILIES[FAMILY_ORDER[1]])

local TextService = game:GetService("TextService")
local MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local TEXT_SCALE = MOBILE and 1.22 or 1.15

local ROW_H         = MOBILE and 80 or 70
local ROW_H_COMPACT = MOBILE and 50 or 46
local CAT_H         = MOBILE and 44 or 42
local SEARCH_H      = MOBILE and 44 or 42
local TRACK_W       = MOBILE and 48 or 42
local TRACK_H       = MOBILE and 26 or 24
local KNOB_D        = MOBILE and 20 or 18
local KNOB_PAD      = 3
local KNOB_ON       = TRACK_W - KNOB_D - KNOB_PAD
local HIT           = MOBILE and 31 or 28
local GLYPH         = MOBILE and 23 or 20
local CHIP_H        = MOBILE and 28 or 22
local CHIP_PAD      = MOBILE and 12 or 10
local CHIP_MIN      = CHIP_H + 10

local function lum(c) return 0.299 * c.R + 0.587 * c.G + 0.114 * c.B end
local function contrastKnob(track)
    return lum(track) > 0.5 and T.dark or T.text
end

local EASE  = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local FAST  = TweenInfo.new(0.14, Enum.EasingStyle.Quad,  Enum.EasingDirection.Out)

local OPEN  = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local CLOSE = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local WIN_FADE = TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local ANIM = { on = true }
local BLOCKED = { on = false }
local function tw(o, ti, p)
    if not ANIM.on then

        for k, v in pairs(p) do pcall(function() o[k] = v end) end
        return nil
    end
    local t = TweenService:Create(o, ti, p) t:Play() return t
end

local KEY_SHORT = {
    LeftShift = "Л. Shift", RightShift = "Пр. Shift", LeftControl = "Л. Ctrl", RightControl = "Пр. Ctrl",
    LeftAlt = "Л. Alt", RightAlt = "Пр. Alt", Space = "Пробел", Backspace = "Backspace",
    Return = "Enter", Delete = "Del", Insert = "Ins", PageUp = "PgUp", PageDown = "PgDn",
    CapsLock = "Caps", Tab = "Tab", Up = "↑", Down = "↓", Left = "←", Right = "→",
    MouseButton1 = "ЛКМ", MouseButton2 = "ПКМ", MouseButton3 = "СКМ",
    MouseWheelUp = "Колесо ↑", MouseWheelDown = "Колесо ↓",
}

-- Исходные идентификаторы нужны для загрузки профилей и назначения клавиш.
local RU = {
    -- Вкладки
    ["Modules"] = "Модули",
    ["Players"] = "Игроки",
    ["Server"] = "Сервер",
    ["Configs"] = "Профили",
    ["Settings"] = "Настройки",
    -- Категории
    ["Favorites"] = "Избранное",
    ["Combat"] = "Бой",
    ["Player"] = "Персонаж",
    ["Visuals"] = "Подсветка",
    ["Teleport"] = "Телепорт",
    ["Safety"] = "Защита",
    ["Utility"] = "Прочее",
    -- Разделы
    ["Murderer + Sheriff"] = "Убийца и шериф",
    ["Sheriff"] = "Шериф",
    ["Murderer"] = "Убийца",
    ["Movement"] = "Движение",
    ["Stats"] = "Параметры",
    ["Player ESP"] = "Подсветка игроков",
    ["World & Render"] = "Мир и графика",
    ["Player Actions"] = "Действия с игроками",
    ["Coins"] = "Монеты",
    ["Protection"] = "Защита",
    ["Awareness"] = "Оповещения",
    ["Actions"] = "Действия",
    -- Функции
    ["Auto Kill"] = "Автоатака",
    ["Aimbot"] = "Автонаведение",
    ["Silent Aim"] = "Скрытое наведение",
    ["Show FOV Circle"] = "Круг прицела",
    ["Gun Through Walls"] = "Выстрел сквозь стены",
    ["Dropped Gun ESP"] = "Подсветка пистолета",
    ["Gun ESP Distance"] = "До пистолета",
    ["Auto Grab Gun"] = "Автоподбор пистолета",
    ["Grab Gun Now"] = "Подобрать пистолет",
    ["Knife Through Walls"] = "Нож сквозь стены",
    ["Instant Knife Throw"] = "Мгновенный бросок",
    ["Fly"] = "Полёт",
    ["Noclip"] = "Проход сквозь стены",
    ["Infinite Jump"] = "Прыжки в воздухе",
    ["Unlock Camera"] = "Свободная камера",
    ["Reset Character"] = "Возродиться",
    ["Nametag ESP"] = "Подписи игроков",
    ["Box ESP"] = "Рамки",
    ["3D Box ESP"] = "Объёмные рамки",
    ["Chams"] = "Обводка",
    ["Role Tags"] = "Метки ролей",
    ["Avatar Icons"] = "Аватары",
    ["Tracers"] = "Линии к игрокам",
    ["ESP Distance Limit"] = "Дальность подсветки",
    ["Skeleton ESP"] = "Скелет",
    ["Footstep Trails"] = "Следы шагов",
    ["Coin ESP"] = "Подсветка монет",
    ["Trap ESP"] = "Подсветка ловушек",
    ["Kill Feed"] = "Лента выбываний",
    ["Fullbright"] = "Яркое освещение",
    ["FPS Boost"] = "Повышение FPS",
    ["Teleport To Player"] = "К игроку",
    ["Fling Player"] = "Отбросить игрока",
    ["Loop Fling"] = "Повторять бросок",
    ["Fling All Players"] = "Отбросить всех",
    ["Auto Fling Murderer"] = "Отбросить убийцу",
    ["Auto Fling Sheriff"] = "Отбросить шерифа",
    ["Auto Collect Coins"] = "Автосбор монет",
    ["Teleport To Nearest Coin"] = "К ближайшей монете",
    ["Anti Fling"] = "Защита от бросков",
    ["Anti Trap"] = "Защита от ловушек",
    ["Murderer Notify"] = "Убийца рядом",
    ["Anti AFK"] = "Защита от простоя",
    ["FPS Cap"] = "Ограничение FPS",
    ["Rejoin"] = "Перезайти",
    ["Server Hop"] = "Сменить сервер",
    ["Walk Speed"] = "Скорость бега",
    ["Jump Power"] = "Сила прыжка",
    ["Field of View"] = "Угол обзора",
    -- Настройки
    ["Snap Height"] = "Высота выстрела",
    ["FOV"] = "Радиус прицела",
    ["Speed"] = "Скорость",
    ["Fill Body"] = "Заливка силуэта",
    ["Origin"] = "Начало линий",
    ["Max Distance"] = "Дальность",
    ["Trail Length"] = "Длина следа",
    ["Include My Own"] = "Мои следы",
    ["Target"] = "Цель",
    ["FPS Limit"] = "Предел FPS",
    ["Accent"] = "Цвет акцента",
    ["Font"] = "Шрифт",
    ["Text Size"] = "Размер текста",
    ["Opacity"] = "Непрозрачность",
    ["Categories"] = "Категории",
    ["Search Bar"] = "Поиск",
    ["Compact Rows"] = "Компактный вид",
    ["Width"] = "Ширина окна",
    ["Height"] = "Высота окна",
    ["Recenter Window"] = "Вернуть окно в центр",
    ["Show Descriptions"] = "Описания функций",
    ["Show Keybinds"] = "Горячие клавиши",
    ["Animations"] = "Анимация",
    ["Smooth Scrolling"] = "Плавная прокрутка",
    ["Smooth Dragging"] = "Плавное перемещение",
    ["Menu Toggle Key"] = "Клавиша меню",
    ["Auto Save Toggles"] = "Автосохранение переключателей",
    ["Clear All Keybinds"] = "Сбросить горячие клавиши",
    ["Unfavorite All"] = "Очистить избранное",
    ["Reset All Settings"] = "Сбросить настройки",
    ["Compatibility Report"] = "Отчёт о совместимости",
    ["Replay Tour"] = "Повторить обучение",
    ["Unload Mono"] = "Закрыть CHILE PROJECT",
    ["Module"] = "Модуль",
    -- Варианты в списках
    ["Mint"] = "Мятный",
    ["Gray"] = "Серый",
    ["Orange"] = "Оранжевый",
    ["White"] = "Белый",
    ["Blue"] = "Голубой",
    ["Green"] = "Зелёный",
    ["Red"] = "Красный",
    ["Purple"] = "Фиолетовый",
    ["Small"] = "Мелкий",
    ["Normal"] = "Обычный",
    ["Large"] = "Крупный",
    ["Huge"] = "Очень крупный",
    ["Left"] = "Слева",
    ["Right"] = "Справа",
    ["Bottom"] = "Снизу",
    ["Top"] = "Сверху",
    ["Bottom Left"] = "Слева внизу",
    ["Bottom Right"] = "Справа внизу",
    ["Center"] = "По центру",
    ["Mouse"] = "У курсора",
}
local function uiName(id)
    return RU[id] or id
end

local function optionLabel(cfg, value)
    if value == nil then return "не выбрано" end
    -- Имена игроков и названия шрифтов показываем без перевода.
    if cfg.GetValues or cfg.Title == "Font" then return tostring(value) end
    return uiName(tostring(value))
end

local lowerRU = { ["Ё"] = "е", ["ё"] = "е" }
for code = 1040, 1071 do lowerRU[utf8.char(code)] = utf8.char(code + 32) end
local function searchText(s)
    return ((s or ""):lower():gsub("[\208\209][\128-\191]", lowerRU))
end

local function spaceName(s)
    s = s:gsub("(%l)(%u)", "%1 %2")
    s = s:gsub("(%u)(%u%l)", "%1 %2")
    return s
end

local function keyLabel(name)
    if not name then return nil end
    return KEY_SHORT[name] or name:upper()
end

local NAME_CHARS = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
local function randName(min, max)
    local n = math.random(min or 12, max or 22)
    local b = table.create(n)
    for i = 1, n do
        local k = math.random(1, #NAME_CHARS)
        b[i] = NAME_CHARS:sub(k, k)
    end
    return table.concat(b)
end

local BASE_PROPS = {
    "BackgroundTransparency", "TextTransparency", "TextStrokeTransparency",
    "ImageTransparency", "ScrollBarImageTransparency", "Transparency",
}

local BASE_BY_CLASS = {}
local function basePropsFor(class)
    local list = BASE_BY_CLASS[class]
    if list then return list end
    list = {}
    local made, probe = pcall(Instance.new, class)
    if made then
        for i = 1, #BASE_PROPS do
            local prop = BASE_PROPS[i]
            local ok, v = pcall(function() return probe[prop] end)
            if ok and type(v) == "number" then
                list[#list + 1] = { prop, "_base_" .. prop }
            end
        end
        probe:Destroy()
        BASE_BY_CLASS[class] = list
    end
    return list
end

local function recordBase(o)
    local list = basePropsFor(o.ClassName)
    for i = 1, #list do
        local e = list[i]
        o:SetAttribute(e[2], o[e[1]])
    end
end

local function new(class, props, kids)
    local o = Instance.new(class)
    o.Name = randName()
    for k, v in pairs(props or {}) do if k ~= "Parent" then o[k] = v end end
    recordBase(o)
    for _, c in ipairs(kids or {}) do c.Parent = o end
    if props and props.Parent then o.Parent = props.Parent end
    return o
end

local function mountPoint()
    if typeof(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and typeof(h) == "Instance" then return h end
    end
    if typeof(get_hidden_gui) == "function" then
        local ok, h = pcall(get_hidden_gui)
        if ok and typeof(h) == "Instance" then return h end
    end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then
        local ok2 = pcall(function() return #cg:GetChildren() end)
        if ok2 then return cg end
    end
    local lp = Players.LocalPlayer
    return lp and lp:FindFirstChildOfClass("PlayerGui") or game:GetService("CoreGui")
end

local function protect(gui)
    local fns = {}
    if typeof(syn) == "table" and typeof(syn.protect_gui) == "function" then fns[#fns + 1] = syn.protect_gui end
    if typeof(protectgui) == "function" then fns[#fns + 1] = protectgui end
    if typeof(protect_gui) == "function" then fns[#fns + 1] = protect_gui end
    for _, fn in ipairs(fns) do
        if pcall(fn, gui) then return end
    end
end

local function panel(props, radius)
    radius = radius or 8
    local p = { BackgroundColor3 = T.panel, BorderSizePixel = 0 }
    local class = "Frame"
    for k, v in pairs(props or {}) do
        if k == "Class" then class = v else p[k] = v end
    end
    if class == "ImageButton" or class == "TextButton" then
        p.AutoButtonColor = false
        if class == "TextButton" then p.Text = p.Text or "" end
    end
    local o = new(class, p)
    new("UICorner", { CornerRadius = UDim.new(0, radius), Parent = o })
    return o
end

local function fadeEnds(inst, vertical, head, tail)
    head = head or 0.12
    tail = tail or 0.12
    return new("UIGradient", {
        Rotation = vertical and 90 or 0, Parent = inst,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(head, 0),
            NumberSequenceKeypoint.new(1 - tail, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })
end

local SCROLLERS = {}
local SMOOTH = { scroll = true, drag = false }
local WHEEL_IMPULSE = 950
local SCROLL_DECAY = 7
local SCROLL_MAX_VEL = 9000

local function shownOnScreen(o)
    local node = o
    while node and node:IsA("GuiObject") do
        if not node.Visible then return false end
        node = node.Parent
    end
    return node ~= nil
end

local function scrollerAt(x, y)
    local best, bestZ = nil, -math.huge
    for i = 1, #SCROLLERS do
        local e = SCROLLERS[i]
        local sf = e.sf
        if sf.Parent and not e.frozen and shownOnScreen(sf) then
            local p, sz = sf.AbsolutePosition, sf.AbsoluteSize
            if x >= p.X and x <= p.X + sz.X and y >= p.Y and y <= p.Y + sz.Y then
                local z = sf.ZIndex
                if z >= bestZ then best, bestZ = e, z end
            end
        end
    end
    return best
end

local function maxScroll(sf, horiz)
    if horiz then return math.max(0, sf.AbsoluteCanvasSize.X - sf.AbsoluteWindowSize.X) end
    return math.max(0, sf.AbsoluteCanvasSize.Y - sf.AbsoluteWindowSize.Y)
end

local function stepScrollers(dt)
    local d = math.min(dt, 0.05)
    local k = math.exp(-SCROLL_DECAY * d)
    for i = 1, #SCROLLERS do
        local e = SCROLLERS[i]
        local sf = e.sf
        if sf.Parent and e.vel and e.vel ~= 0 then
            local horiz = e.horizontal
            local lim = maxScroll(sf, horiz)
            local cur = horiz and sf.CanvasPosition.X or sf.CanvasPosition.Y
            local nxt = cur + e.vel * d
            e.vel = e.vel * k
            if nxt <= 0 then
                nxt, e.vel = 0, 0
            elseif nxt >= lim then
                nxt, e.vel = lim, 0
            elseif math.abs(e.vel) < 3 then
                e.vel = 0
            end
            sf.CanvasPosition = horiz and Vector2.new(nxt, 0) or Vector2.new(0, nxt)
        end
    end
end

local function scrollerEntry(sf)
    for i = 1, #SCROLLERS do
        if SCROLLERS[i].sf == sf then return SCROLLERS[i] end
    end
end

local function customScrollbar(sf, inset)
    sf.ScrollBarThickness = 0
    local bar = new("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -(inset or 2), 0, 0),
        Size = UDim2.fromOffset(3, 0),
        BackgroundColor3 = T.stroke, BackgroundTransparency = 0.25,
        BorderSizePixel = 0, Visible = false, ZIndex = 30, Parent = sf.Parent,
    })
    new("UICorner", { CornerRadius = UDim.new(1, 0), Parent = bar })
    local grad = fadeEnds(bar, true, 0.18, 0.18)
    sf.ScrollingEnabled = true
    SCROLLERS[#SCROLLERS + 1] = { sf = sf, bar = bar, grad = grad, inset = inset or 2 }
    return bar
end

local function updateScrollbars()
    for i = 1, #SCROLLERS do
        local e = SCROLLERS[i]
        local sf, bar = e.sf, e.bar
        if sf.Parent and bar.Parent then
            local horiz = e.horizontal
            if e.wasHoriz ~= horiz then
                e.wasHoriz = horiz
                e.h, e.pos = nil, nil
                bar.AnchorPoint = horiz and Vector2.new(0, 0) or Vector2.new(1, 0)
                if e.grad then e.grad.Rotation = horiz and 0 or 90 end
            end
            local view   = horiz and sf.AbsoluteWindowSize.X or sf.AbsoluteWindowSize.Y
            local canvas = horiz and sf.AbsoluteCanvasSize.X or sf.AbsoluteCanvasSize.Y
            if canvas <= view + 1 or view < 1 then
                if bar.Visible then bar.Visible = false end
            else
                local h = math.max(24, math.floor(view * view / canvas))
                local at = horiz and sf.CanvasPosition.X or sf.CanvasPosition.Y
                local prog = math.clamp(at / (canvas - view), 0, 1)
                local rel = sf.AbsolutePosition - sf.Parent.AbsolutePosition
                local p = math.floor((horiz and rel.X or rel.Y) + (view - h) * prog)
                if not bar.Visible then bar.Visible = true end
                if e.h ~= h then
                    e.h = h
                    bar.Size = horiz and UDim2.fromOffset(h, 3) or UDim2.fromOffset(3, h)
                end
                if e.pos ~= p then
                    e.pos = p
                    if horiz then
                        bar.Position = UDim2.fromOffset(p,
                            math.floor(rel.Y + sf.AbsoluteWindowSize.Y - 3 - e.inset))
                    else
                        bar.Position = UDim2.new(1, -e.inset, 0, p)
                    end
                end
            end
        end
    end
end

local function stroke(parent, color, radius, transparency)
    local st = new("UIStroke", {
        Color = color or T.stroke, Thickness = 1,
        Transparency = transparency or 0.25,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent,
    })

    st:SetAttribute("BaseTransparency", st.Transparency)
    return st
end

local function text(props)
    local p = {
        BackgroundTransparency = 1, Font = FONT, TextColor3 = T.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    for k, v in pairs(props or {}) do p[k] = v end
    local fit = p.Fit
    p.Fit = nil
    if fit then p.TextScaled = true end
    local base = p.TextSize or 14
    p.TextSize = math.floor(base * TEXT_SCALE + 0.5)
    local o = new("TextLabel", p)
    if fit then new("UITextSizeConstraint", { MinTextSize = 10, MaxTextSize = p.TextSize, Parent = o }) end
    o:SetAttribute("FontRole", p.Font == FONT_BOLD and "bold" or (p.Font == FONT_REG and "reg" or "med"))

    o:SetAttribute("BaseTextSize", base)
    return o
end

-- Эмблема CHILE PROJECT. Используются только элементы интерфейса Roblox.
local function chileMark(parent, side, order)
    local tile = panel({
        Size = UDim2.fromOffset(side, side), LayoutOrder = order or 1,
        BackgroundColor3 = Color3.new(1,1,1), ZIndex = 5, Parent = parent,
    }, math.floor(side * 0.31))
    new("UIGradient", {Color = ColorSequence.new(Color3.fromRGB(39,91,102), Color3.fromRGB(21,48,64)),
        Rotation = 70, Parent = tile})
    stroke(tile, Color3.fromRGB(79,152,164), 0, 0.2)
    for i, c in ipairs({ T.mint, T.blue }) do
        panel({AnchorPoint = Vector2.new(0.5,0.5), Position = UDim2.fromScale(i == 1 and 0.38 or 0.63, i == 1 and 0.55 or 0.45),
            Size = UDim2.fromScale(0.157,0.59), Rotation = 22, BackgroundColor3 = c, ZIndex = 6, Parent = tile}, 6)
    end
    return tile
end

-- Значки рисуются локально в координатах 24 × 24.
local shapes = {
    ["refresh-cw"] = {{3,11,5,7,9,4,14,4,18,6,21,10},{21,5,21,10,16,10},
                      {21,14,18,18,14,20,9,20,5,17,3,14},{3,19,3,14,8,14}},
    ["panels-top-left"] = {{4,4,20,4,20,20,4,20,4,4},{4,9,20,9},{10,9,10,20}},
    ["rows-3"] = {{4,5,20,5},{4,12,20,12},{4,19,20,19}},
    minus = {{5,12,19,12}}, x = {{6,6,18,18},{18,6,6,18}},
    maximize = {{9,4,4,4,4,9},{15,4,20,4,20,9},{4,15,4,20,9,20},{15,20,20,20,20,15}},
    minimize = {{4,9,9,9,9,4},{15,4,15,9,20,9},{4,15,9,15,9,20},{15,20,15,15,20,15}},
    ["arrow-left"] = {{11,5,4,12,11,19},{4,12,20,12}},
    ["chevron-down"] = {{6,9,12,15,18,9}}, check = {{4,12,10,18,20,6}},
    star = {{12,2.8,15,9,22,10,17,14.8,18.2,21,12,17.7,5.8,21,7,14.8,2,10,9,9,12,2.8}},
    crosshair = {{12,2,12,7},{12,17,12,22},{2,12,7,12},{17,12,22,12}},
    eye = {{2,12,6,7.5,10,6,14,6,18,7.5,22,12,18,16.5,14,18,10,18,6,16.5,2,12}},
    shield = {{12,2.5,20,6,19.5,14,17,18,12,21.5,7,18,4.5,14,4,6,12,2.5}},
    user = {{4.5,20.5,5,17.5,8,15,16,15,19,17.5,19.5,20.5}},
    ["map-pin"] = {{12,22,6,15,4.5,10,5,7,8,4,12,3,16,4,19,7,19.5,10,18,15,12,22}},
    wrench = {{15,3,11,5,10,10,3,17,3,20,6,21,14,13,19,12,21,8,17,9,14,6,15,3}},
    search = {{15,15,21,21}},
    keyboard = {{5,10,6,10},{9,10,10,10},{13,10,14,10},{17,10,18,10},{8,14,16,14}},
    copy = {{6,15,4,15,4,4,15,4,15,6}},
    heart = {{12,21,3,12,2.5,8,5,5,9,5,12,8,15,5,19,5,21.5,8,21,12,12,21}},
}
local function setIcon(im, name)
    im:ClearAllChildren()
    local width = math.max(1.35, im.Size.X.Offset * 0.077)
    local function part(x, y, w, h, radius, angle, outline)
        local f = new("Frame", {AnchorPoint = Vector2.new(0.5,0.5),
            Position = UDim2.fromScale(x/24, y/24), Size = UDim2.fromScale(w/24, h/24),
            BackgroundTransparency = outline and 1 or 0, BackgroundColor3 = im.ImageColor3,
            Rotation = angle or 0, BorderSizePixel = 0, Parent = im})
        if radius then new("UICorner", {CornerRadius = UDim.new(radius,0), Parent = f}) end
        if outline then
            new("UIStroke", {Color = im.ImageColor3, Thickness = width, Parent = f})
        end
    end
    for _, points in ipairs(shapes[name] or {}) do
        for i = 1,#points-3,2 do
            local x,y = points[i],points[i+1]
            local dx,dy = points[i+2]-x,points[i+3]-y
            part(x+dx/2, y+dy/2, math.sqrt(dx*dx+dy*dy)+0.95, 1.95, nil, math.deg(math.atan2(dy,dx)))
        end
    end
    if name == "ellipsis-vertical" then
        for i=5,19,7 do part(12,i,3.2,3.2,0.5) end
    elseif name == "search" then part(10,10,13,13,0.5,nil,true)
    elseif name == "crosshair" then part(12,12,14,14,0.5,nil,true)
    elseif name == "user" then part(12,7.5,8,8,0.5,nil,true)
    elseif name == "eye" then part(12,12,6,6,0.5,nil,true)
    elseif name == "map-pin" then part(12,10,5,5,0.5,nil,true)
    elseif name == "keyboard" then part(12,12,20,13,0.16,nil,true)
    elseif name == "copy" then part(15,15,12,12,0.12,nil,true)
    elseif name == "box" then part(12,12,16,16,0.16,nil,true) end
    return im
end

local function icon(name, props)
    local p = { BackgroundTransparency = 1, ImageColor3 = T.dim, Size = UDim2.fromOffset(24, 24) }
    for k, v in pairs(props or {}) do p[k] = v end
    local im = new("ImageLabel", p)
    im:GetPropertyChangedSignal("ImageColor3"):Connect(function()
        for _, piece in ipairs(im:GetChildren()) do
            if piece:IsA("Frame") then
                piece.BackgroundColor3 = im.ImageColor3
                local edge = piece:FindFirstChildOfClass("UIStroke")
                if edge then edge.Color = im.ImageColor3 end
            end
        end
    end)
    return setIcon(im, name)
end

local MonoUI = {}
MonoUI.__index = MonoUI

function MonoUI.new(cfg)
    cfg = cfg or {}
    local self = setmetatable({}, MonoUI)
    self.cfg = cfg
    self.categories, self.tabs, self.allModules = {}, {}, {}
    self.sections, self._order = {}, 0
    self.activeCategory, self.activeTab = nil, nil
    self.search = ""

    local mount = mountPoint()
    if getgenv and getgenv().__mono_gui then
        pcall(function() getgenv().__mono_gui:Destroy() end)
    end
    self.gui = new("ScreenGui", {
        ResetOnSpawn = false, IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, AutoLocalize = false,
    })
    protect(self.gui)
    self.gui.Parent = mount
    if getgenv then
        getgenv().__mono_gui = self.gui
        getgenv().MONOUI = self
    end
    if STATE and STATE.onCleanup then
        local g = self.gui; STATE.onCleanup(function() pcall(function() g:Destroy() end) end)
    end

    local W, H = cfg.Width or 820, cfg.Height or 520
    local function phoneBounds()
        local vp = self.gui.AbsoluteSize
        if vp.X < 1 or vp.Y < 1 then
            vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(900, 500)
        end
        local inset = GuiService:GetGuiInset()
        return math.clamp(math.floor(vp.X - 24), 1, 1100),
            math.clamp(math.floor(vp.Y - inset.Y - 24), 1, 720)
    end
    if MOBILE then W, H = phoneBounds() end
    self.root = panel({
        Class = "CanvasGroup",
        AnchorPoint = Vector2.new(0, 0), Position = UDim2.fromOffset(0, 0),
        Size = UDim2.fromOffset(W, H), BackgroundColor3 = T.root, ZIndex = 2, Parent = self.gui,
    }, 19)
    self.rootStroke = stroke(self.root, Color3.new(1,1,1), 19, 0.17)
    new("UIGradient", {Color = ColorSequence.new(Color3.fromRGB(76,153,161), Color3.fromRGB(68,79,112)),
        Rotation = 53, Parent = self.rootStroke})
    new("UIGradient", {Color = ColorSequence.new(Color3.new(1,1,1), Color3.fromRGB(208,221,242)),
        Rotation = 72, Parent = self.root})

    function self:Recenter()
        local space = self.gui.AbsoluteSize
        if space.X < 1 then
            space = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
                or Vector2.new(1280, 720)
        end
        local rw, rh = self.root.AbsoluteSize.X, self.root.AbsoluteSize.Y
        if rw < 1 then rw, rh = W, H end

        local inset = GuiService:GetGuiInset()
        local usableY = space.Y - inset.Y
        self.root.Position = UDim2.fromOffset(
            math.floor((space.X - rw) / 2 + 0.5),
            inset.Y + math.floor((usableY - rh) / 2 + 0.5))
    end
    self:Recenter()

    task.defer(function() self:Recenter() end)

    local TOPBAR_H = MOBILE and 98 or 106
    local LOGO_ROW = MOBILE and 52 or 58
    local top = new("Frame", {
        Size = UDim2.new(1, 0, 0, TOPBAR_H), BackgroundTransparency = 1,
        ZIndex = 3, Parent = self.root,
    })

    local brandRow = new("Frame", {
        Position = UDim2.fromOffset(22, 0), Size = UDim2.new(0, 0, 0, LOGO_ROW),
        AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
        ZIndex = 4, Parent = top,
    })
    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = brandRow,
    })

    local mark = chileMark(brandRow, 36)
    local brand = new("TextLabel", {
        Text = cfg.Title or "CHILE PROJECT", Font = Enum.Font.BuilderSansExtraBold,
        TextSize = 19, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundTransparency = 1, Size = UDim2.fromOffset(162, LOGO_ROW),
        LayoutOrder = 2, ZIndex = 5, Parent = brandRow,
    })
    local version = panel({
        Size = UDim2.fromOffset(48, 22), BackgroundColor3 = T.selected,
        LayoutOrder = 3, ZIndex = 4, Parent = brandRow,
    }, 7)
    new("TextLabel", {
        Text = cfg.Version or "MM2", Font = Enum.Font.SourceSansBold, TextSize = 14,
        TextColor3 = T.mint, BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = version,
    })

    local tabHolder = new("Frame", {
        Position = UDim2.fromOffset(16, LOGO_ROW), Size = UDim2.new(1, -32, 0, TOPBAR_H - LOGO_ROW - 10),
        BackgroundTransparency = 1, ZIndex = 3, Parent = top,
    })
    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = tabHolder,
    })
    self.tabHolder = tabHolder

    local function iconRow(width, gap)
        local f = new("Frame", {
            Size = UDim2.fromOffset(width, LOGO_ROW), BackgroundTransparency = 1,
            ZIndex = 3, Parent = top,
        })
        new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, gap), Parent = f,
        })
        return f
    end
    local TOOL_W, WIN_W = HIT * 2 + 6, HIT * 3 + 12
    self.midIcons = iconRow(TOOL_W, 6)
    self.winIcons = iconRow(WIN_W, 6)

    local function topIcon(parent, name, cb, hoverColor)
        local b = new("TextButton", {
            Size = UDim2.fromOffset(HIT, HIT), BackgroundTransparency = 0.15, BackgroundColor3 = T.panel, BorderSizePixel = 0, Text = "",
            AutoButtonColor = false, LayoutOrder = #parent:GetChildren(),
            ZIndex = 4, Parent = parent,
        })
        new("UICorner", {CornerRadius = UDim.new(0, 9), Parent = b})
        local im = icon(name, {
            Size = UDim2.fromOffset(GLYPH, GLYPH), AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.dim, ZIndex = 5, Parent = b,
        })
        b.MouseEnter:Connect(function()
            if BLOCKED.on then return end
            tw(b, FAST, {BackgroundColor3 = T.panelHover})
            tw(im, FAST, { ImageColor3 = hoverColor or T.text })
        end)
        b.MouseLeave:Connect(function()
            tw(b, FAST, {BackgroundColor3 = T.panel})
            tw(im, FAST, { ImageColor3 = im:GetAttribute("Active") and T.star or T.dim })
        end)
        if cb then b.MouseButton1Click:Connect(cb) end
        return b, im
    end
    self.refreshImg = select(2, topIcon(self.midIcons, "refresh-cw", function() self:Reload() end))
    self.layoutImg = select(2, topIcon(self.midIcons, "panels-top-left", function()
        self:SetCompact(not self.compact)
    end))
    topIcon(self.winIcons, "minus", function() self:Minimize() end)
    self.fullImg = select(2, topIcon(self.winIcons, "maximize", function() self:ToggleFullscreen() end))

    topIcon(self.winIcons, "x", function()
        if self.onCloseRequest then self.onCloseRequest() else self:Destroy() end
    end, Color3.fromRGB(255, 92, 92))

    local topRule = new("Frame", {
        Position = UDim2.fromOffset(0, TOPBAR_H), Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = T.stroke, BackgroundTransparency = 0.35,
        BorderSizePixel = 0, ZIndex = 5, Parent = self.root,
    })

    new("UIGradient", {
        Parent = topRule,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.04, 0),
            NumberSequenceKeypoint.new(0.96, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })

    local SIDE_W = MOBILE and 196 or 202
    local side = new("Frame", {
        Position = UDim2.fromOffset(0, TOPBAR_H + 13), Size = UDim2.new(0, SIDE_W, 1, -TOPBAR_H - 13),
        BackgroundTransparency = 1, ZIndex = 3, Parent = self.root,
    })
    self.catHeader = text({
        Text = "Категории", Font = FONT_BOLD, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(18, 4), Size = UDim2.fromOffset(160, 20),
        ZIndex = 4, Parent = side,
    })
    self.side = side
    self.SIDE_W, self.TOPBAR_H = SIDE_W, TOPBAR_H
    side.ClipsDescendants = true
    self.catList = new("ScrollingFrame", {
        Position = UDim2.fromOffset(8, 42), Size = UDim2.new(0, SIDE_W - 16, 1, -54),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
        CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 3, Parent = side,
    })
    new("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = self.catList })
    customScrollbar(self.catList)

    local content = new("Frame", {
        Position = UDim2.fromOffset(SIDE_W, TOPBAR_H + 13),
        Size = UDim2.new(1, -SIDE_W - 16, 1, -TOPBAR_H - 27),
        BackgroundTransparency = 1, ZIndex = 3, Parent = self.root,
    })

    local searchBox = panel({
        Size = UDim2.new(1, -8, 0, SEARCH_H), BackgroundColor3 = T.inset, ZIndex = 3, Parent = content,
    }, 8)
    self.searchBox = searchBox
    stroke(searchBox, T.stroke, 8, 0.4)
    icon("search", {
        Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 11, 0.5, 0), ImageColor3 = T.dim, ZIndex = 4, Parent = searchBox,
    })
    self.searchInput = new("TextBox", {
        BackgroundTransparency = 1, Text = "", PlaceholderText = "Найти функцию…",
        TextColor3 = T.text, PlaceholderColor3 = T.dim, Font = FONT_REG, TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
        Position = UDim2.fromOffset(42, 0), Size = UDim2.new(1, -54, 1, 0),
        ZIndex = 4, Parent = searchBox,
    })
    self.searchInput.Focused:Connect(function()
        tw(searchBox:FindFirstChildOfClass("UIStroke"), FAST, {Color = T.onTrack})
        if BLOCKED.on then self.searchInput:ReleaseFocus() end
    end)
    self.searchInput.FocusLost:Connect(function()
        tw(searchBox:FindFirstChildOfClass("UIStroke"), FAST, {Color = T.stroke})
    end)
    self.searchInput:GetPropertyChangedSignal("Text"):Connect(function()
        self.search = searchText(self.searchInput.Text)
        self:Refresh()
    end)

    self.content = content

    self.edgeStrip = new("Frame", {
        Position = UDim2.fromOffset(0, TOPBAR_H + 13),
        Size = UDim2.new(0, 16, 1, -TOPBAR_H - 13),
        BackgroundTransparency = 1, Visible = false, ZIndex = 8, Parent = self.root,
    })
    self.modList = new("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 54), Size = UDim2.new(1, 0, 1, -54),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
        ScrollBarImageColor3 = T.stroke,
        CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 3, Parent = content,
    })
    new("UIPadding", { PaddingRight = UDim.new(0, 8), Parent = self.modList })
    new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = self.modList })
    customScrollbar(self.modList)

    local dv = new("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5, Parent = self.root,
    })
    self.dividerLine = new("Frame", {
        Position = UDim2.fromOffset(SIDE_W, TOPBAR_H + 1),
        Size = UDim2.new(0, 1, 1, -TOPBAR_H - 1),
        BackgroundColor3 = T.stroke, BackgroundTransparency = 0.35,
        BorderSizePixel = 0, ZIndex = 5, Parent = dv,
    })

    new("UIGradient", {
        Rotation = 90, Parent = self.dividerLine,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.14, 0),
            NumberSequenceKeypoint.new(0.94, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })

    self.scrim = new("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        BorderSizePixel = 0, ZIndex = 19, Visible = false, Parent = self.root,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 19), Parent = self.scrim })
    self.scrim.MouseButton1Click:Connect(function() self:CloseDrawer() end)

    self.drawer = panel({
        Class = "TextButton", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, math.min(W, 358), 1, 0), BackgroundColor3 = T.inset,
        AutoButtonColor = false, ZIndex = 20, Visible = false, Parent = self.root,
    }, 10)
    stroke(self.drawer, T.stroke, 10, 0.3)
    self.drawerTitle = text({
        Text = "Настройки", Font = FONT_BOLD, Fit = true, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(53, 0), Size = UDim2.new(1, -65, 0, 48), TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 21, Parent = self.drawer,
    })
    local backBtn = new("TextButton", {
        Size = UDim2.fromOffset(HIT, HIT), Position = UDim2.fromOffset(14, 11),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 22, Parent = self.drawer,
    })
    local backImg = icon("arrow-left", {
        Size = UDim2.fromOffset(GLYPH, GLYPH), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.sub, ZIndex = 23, Parent = backBtn,
    })
    backBtn.MouseEnter:Connect(function() tw(backImg, FAST, { ImageColor3 = T.text }) end)
    backBtn.MouseLeave:Connect(function() tw(backImg, FAST, { ImageColor3 = T.sub }) end)
    backBtn.MouseButton1Click:Connect(function() self:CloseDrawer() end)

    self.drawerBody = new("ScrollingFrame", {
        Position = UDim2.fromOffset(14, 50), Size = UDim2.new(1, -28, 1, -62),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
        CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ZIndex = 21, Parent = self.drawer,
    })
    new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = self.drawerBody })
    customScrollbar(self.drawerBody)

    self.root.GroupTransparency = 1
    if self.rootStroke then self.rootStroke.Transparency = 1 end
    task.delay(5, function()
        if not self._presented and not self._destroyed then self:Present() end
    end)

    local function layoutHeader()
        local w = self.root.AbsoluteSize.X
        if w < 1 then w = W end
        local tight = w < 525
        local pad = tight and 8 or 18
        local room = w - WIN_W - TOOL_W - 2*pad - 18
        local iconSize = tight and 29 or 36
        mark.Size = UDim2.fromOffset(iconSize,iconSize)
        brandRow.Position = UDim2.fromOffset(pad,0)
        local split = room < 155
        brand.Text = split and "CHILE\nPROJECT" or (cfg.Title or "CHILE PROJECT")
        brand.TextSize = split and 12 or (tight and 14 or 19)
        brand.Size = UDim2.fromOffset(split and 61 or (tight and 125 or 160),LOGO_ROW)
        version.Visible = not tight
        self.winIcons.Position = UDim2.new(1,-WIN_W-pad,0,0)
        self.midIcons.Position = UDim2.new(1,-WIN_W-pad-TOOL_W-8,0,0)
        tabHolder.Position = UDim2.fromOffset(pad,LOGO_ROW)
        tabHolder.Size = UDim2.new(1,-2*pad,0,TOPBAR_H-LOGO_ROW-10)
        local gap = tight and 3 or 6
        tabHolder:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0,gap)
        local available = w - 2*pad - 4*gap
        local weights = tight and {0.18,0.18,0.17,0.21,0.26} or {0.2,0.2,0.2,0.2,0.2}
        local left = available
        for i,tab in ipairs(self.tabs) do
            local width = i == 5 and left or math.floor(available * weights[i])
            left = left-width
            tab.button.Size = UDim2.new(0,width,1,0)
            tab.maxSize.MaxTextSize = math.min(math.floor(15*TEXT_SCALE+0.5),
                tight and math.clamp(math.floor(available/21.5),11,18) or 22)
        end
    end
    self._layoutHeader = layoutHeader
    self.root:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutHeader)
    layoutHeader()

    keep(RunService.Heartbeat:Connect(function(dt)
        if self._dragGoal then
            local c = self._dragCur
            if not c then
                c = { X = self.root.Position.X.Offset, Y = self.root.Position.Y.Offset }
                self._dragCur = c
            end
            local a = 1 - math.exp(-26 * math.min(dt, 0.05))
            c.X = c.X + (self._dragGoal.X - c.X) * a
            c.Y = c.Y + (self._dragGoal.Y - c.Y) * a
            if math.abs(self._dragGoal.X - c.X) < 0.35 and math.abs(self._dragGoal.Y - c.Y) < 0.35 then
                c.X, c.Y = self._dragGoal.X, self._dragGoal.Y
                if not self._dragging then self._dragGoal = nil; self._dragCur = nil end
            end
            local px, py = math.floor(c.X + 0.5), math.floor(c.Y + 0.5)
            if self.root.Position.X.Offset ~= px or self.root.Position.Y.Offset ~= py then
                self.root.Position = UDim2.fromOffset(px, py)
            end
        end
        if self.minimized or not self.root.Visible or not self.gui.Enabled then return end
        if SMOOTH.scroll then stepScrollers(dt) end
        updateScrollbars()
    end))

    local SINK = "MonoWheelSink"
    local sunk = false
    local function setSink(on)
        if on == sunk then return end
        sunk = on
        if on then
            ContextActionService:BindActionAtPriority(SINK, function()
                return Enum.ContextActionResult.Sink
            end, false, Enum.ContextActionPriority.High.Value + 200, Enum.UserInputType.MouseWheel)
        else
            pcall(function() ContextActionService:UnbindAction(SINK) end)
        end
    end
    self._releaseWheel = function() setSink(false) end

    local sinkAt = 0
    keep(RunService.Heartbeat:Connect(function()
        if self._destroyed or self.minimized
            or not self.root.Visible or not self.gui.Enabled then
            setSink(false)
            return
        end
        local now = os.clock()
        if now - sinkAt < 0.05 then return end
        sinkAt = now
        local m = UserInputService:GetMouseLocation()
        local ins = GuiService:GetGuiInset()
        local e = scrollerAt(m.X - ins.X, m.Y - ins.Y)
        setSink(e ~= nil and (SMOOTH.scroll or e.horizontal ~= nil))
    end))

    keep(UserInputService.InputChanged:Connect(function(i)
        if i.UserInputType ~= Enum.UserInputType.MouseWheel then return end
        if self.minimized or not self.root.Visible or not self.gui.Enabled then return end
        local m = UserInputService:GetMouseLocation()
        local ins = GuiService:GetGuiInset()
        local e = scrollerAt(m.X - ins.X, m.Y - ins.Y)
        if not e then return end
        if SMOOTH.scroll then
            e.vel = math.clamp((e.vel or 0) - i.Position.Z * WHEEL_IMPULSE, -SCROLL_MAX_VEL, SCROLL_MAX_VEL)
        elseif e.horizontal then
            local sf = e.sf
            sf.CanvasPosition = Vector2.new(
                math.clamp(sf.CanvasPosition.X - i.Position.Z * 60, 0, maxScroll(sf, true)), 0)
        end
    end))

    self:_drag(top)
    self:_bindInput()
    self._sideShown = true
    self:SetLayout({ side = W < 560 and H >= 405 and "Bottom" or "Left", search = "Top" }, false)
    self:_buildUISettings()
    self:_buildPages()
    self:_buildNotifications()
    self:_buildTour()
    self:_buildBadge()
    if MOBILE then
        local function fitPhone(reflow)
            local space = self.gui.AbsoluteSize
            if self._destroyed or space.X < 1 or space.Y < 1 then return end
            local w, h = phoneBounds()
            if reflow and w == W and h == H then return end
            W, H = w, h
            for _, setting in ipairs(self.uiSettings) do
                local k = setting.Title
                if k == "Width" or k == "Height" then
                    local limit = k == "Width" and w or h
                    setting.Min = math.min(limit, k == "Width" and 296 or 248)
                    setting.Max, setting.Default, setting.Value = limit, limit, nil
                elseif k == "Categories" then
                    setting.Default = w < 560 and h >= 405 and "Bottom" or "Left"
                    self.layout.side = setting.Value or setting.Default
                end
            end
            if not reflow then return end
            local inset = GuiService:GetGuiInset()
            if self.fullscreen then
                self._preSize = UDim2.fromOffset(w, h)
                self._prePos = UDim2.fromOffset(math.floor((space.X - w) / 2),
                    math.floor((space.Y + inset.Y - h) / 2))
                self.root.Size = UDim2.fromOffset(space.X - 12, space.Y - inset.Y - 12)
            else
                self.root.Size = UDim2.fromOffset(w, h)
            end
            self:Recenter()
            self:SetLayout(nil, false)
            local p, s = self.badge.Position, self.badge.AbsoluteSize
            self.badge.Position = self:_clampToScreen(p.X.Offset, p.Y.Offset, s.X, s.Y)
            if self.pageSettings.Visible then self._refreshSettings() end
            if self.tour.host.Visible then
                self:_sizeTourCard()
                self:_tourPlace(self.tour.target)
            end
        end
        fitPhone(false)
        self.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() fitPhone(true) end)
    end
    return self
end

function MonoUI:_bindInput()
    sig(UserInputService.InputBegan):Connect(function(input, processed)
        if not self.gui or not self.gui.Parent then return end

        local name
        local t = input.UserInputType
        if t == Enum.UserInputType.Keyboard then
            name = input.KeyCode.Name
        elseif t == Enum.UserInputType.MouseButton1 then
            name = "MouseButton1"
        elseif t == Enum.UserInputType.MouseButton2 then
            name = "MouseButton2"
        elseif t == Enum.UserInputType.MouseButton3 then
            name = "MouseButton3"
        elseif t == Enum.UserInputType.MouseWheel then
            name = (input.Position.Z > 0) and "MouseWheelUp" or "MouseWheelDown"
        elseif input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
            name = input.KeyCode.Name
        else
            return
        end

        if self.listeningCfg then
            local cfg = self.listeningCfg
            self.listeningCfg = nil
            if name ~= "Escape" then
                cfg.Value = name
                if cfg.Callback then task.spawn(cfg.Callback, name) end
            end
            if cfg._repaint then cfg._repaint() end
            return
        end
        if BLOCKED.on and not self.listening then return end
        if self.listening then
            local m = self.listening
            self:_listen(nil)
            if name == "MouseButton2" or name == "MouseButton3" then m._eatClear = true end
            m:SetBind(name ~= "Escape" and name or nil)
            return
        end

        if processed then return end
        for _, m in ipairs(self.allModules) do
            if m.bind == name and m.row.Parent then
                if m.action then
                    if m.callback then task.spawn(m.callback, true) end
                elseif m.hold then
                    m:Toggle(true)
                else
                    m:Toggle()
                end
            end
        end
    end)

    sig(UserInputService.InputEnded):Connect(function(input)
        if not self.gui or not self.gui.Parent then return end
        local name
        local t = input.UserInputType
        if t == Enum.UserInputType.Keyboard then
            name = input.KeyCode.Name
        elseif t == Enum.UserInputType.MouseButton1 then name = "MouseButton1"
        elseif t == Enum.UserInputType.MouseButton2 then name = "MouseButton2"
        elseif t == Enum.UserInputType.MouseButton3 then name = "MouseButton3"
        else return end
        for _, m in ipairs(self.allModules) do
            if m.hold and m.bind == name and m.row.Parent then m:Toggle(false) end
        end
    end)
end

function MonoUI:_drag(handle, target)
    target = target or self.root
    local dragging, sp, so
    handle.InputBegan:Connect(function(i)

        if target == self.root and self.fullscreen then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, sp, so = true, i.Position, target.Position
            if target == self.root then self._dragging = true end
        end
    end)
    sig(UserInputService.InputEnded):Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            self._dragging = false
        end
    end)
    sig(UserInputService.InputChanged):Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - sp
            if SMOOTH.drag and target == self.root then
                if not self._dragCur then
                    self._dragCur = { X = target.Position.X.Offset, Y = target.Position.Y.Offset }
                end
                self._dragGoal = { X = so.X.Offset + d.X, Y = so.Y.Offset + d.Y }
            else
                target.Position = UDim2.new(so.X.Scale, math.floor(so.X.Offset + d.X + 0.5),
                                            so.Y.Scale, math.floor(so.Y.Offset + d.Y + 0.5))
            end
        end
    end)
end

function MonoUI:Tab(name)
    local btn = panel({
        Class = "TextButton", AutoButtonColor = false,
        Text = uiName(name), Font = FONT_BOLD, TextColor3 = T.dim,
        BackgroundColor3 = T.inset, TextScaled = true,
        Size = UDim2.new(0, 96, 1, 0), LayoutOrder = #self.tabs + 1,
        ZIndex = 5, Parent = self.tabHolder,
    }, 10)
    btn:SetAttribute("FontRole", "bold")
    local cap = new("UITextSizeConstraint", {MinTextSize = 10, MaxTextSize = 18, Parent = btn})
    local underline = panel({
        AnchorPoint = Vector2.new(0.5,1), Position = UDim2.new(0.5,0,1,-2),
        Size = UDim2.new(0.4,0,0,3), BackgroundColor3 = Color3.new(1,1,1),
        Visible = false, ZIndex = 6, Parent = btn,
    }, 2)
    local blend = new("UIGradient", {Color = ColorSequence.new(T.onTrack,T.blue), Parent = underline})
    local tab = { name = name, button = btn, line = underline, gradient = blend, maxSize = cap }
    table.insert(self.tabs, tab)
    self._layoutHeader()

    btn.MouseEnter:Connect(function()
        if BLOCKED.on then return end
        if self.activeTab ~= tab then tw(btn, FAST, { TextColor3 = T.text, BackgroundColor3 = T.panelHover }) end
    end)
    btn.MouseLeave:Connect(function()
        if self.activeTab ~= tab then tw(btn, FAST, { TextColor3 = T.dim, BackgroundColor3 = T.inset }) end
    end)
    btn.MouseButton1Click:Connect(function()
        if BLOCKED.on then return end
        self:SelectTab(tab)
    end)

    if #self.tabs == 1 then task.defer(function() self:SelectTab(tab) end) end
    return tab
end

function MonoUI:SelectTab(tab)
    local changed = self.activeTab ~= tab
    if self.activeTab and changed then
        self.activeTab.line.Visible = false
        tw(self.activeTab.button, FAST, { TextColor3 = T.dim, BackgroundColor3 = T.inset })
    end
    self.activeTab = tab
    tab.line.Visible = true
    tw(tab.button, EASE, { TextColor3 = T.onTrack, BackgroundColor3 = T.selected })
    if not changed then return end

    local function show(on)
        local mods = tab.name == "Modules"
        if self.side then self.side.Visible = mods and (self._sideShown ~= false) end
        if self.content then self.content.Visible = mods end
        self:_setDivider(mods and (self._sideShown ~= false) and self.layout
            and self.layout.side ~= "Bottom", false)
        if self.pagePlayers  then self.pagePlayers.Visible  = tab.name == "Players" end
        if self.pageServer   then self.pageServer.Visible   = tab.name == "Server" end
        if self.pageConfigs then self.pageConfigs.Visible = tab.name == "Configs" end
        if self.pageSettings then self.pageSettings.Visible = tab.name == "Settings" end
    end

    local leavingModules = self._activePage == self.content
    local current = self._activePage
    if current then self:_fade(current, 1, FAST) end
    if leavingModules and self.side and self.side.Visible then
        self:_fade(self.side, 1, FAST)
        self:_setDivider(false, true)
    end
    task.delay(current and 0.10 or 0, function()
        if self.activeTab ~= tab then return end
        show(true)
        local page = (tab.name == "Players" and self.pagePlayers)
            or (tab.name == "Server" and self.pageServer)
            or (tab.name == "Configs" and self.pageConfigs)
            or (tab.name == "Settings" and self.pageSettings)
            or self.content
        self._activePage = page
        if tab.name == "Configs" and self._refreshConfigs then self._refreshConfigs() end
        if tab.name == "Server" and self._refreshServer then self._refreshServer() end
        if tab.name == "Settings" and self._refreshSettings then self._refreshSettings() end
        if page then
            self:_setFade(page, 1)
            self:_fade(page, 0, OPEN)
        end
        if tab.name == "Modules" and self.side then
            self:_setFade(self.side, 1)
            self:_fade(self.side, 0, OPEN)
        end
    end)
end

function MonoUI:Category(name, iconName)
    local cat = { name = name, icon = iconName, modules = {}, ui = self }

    local btn = panel({
        Class = "ImageButton", Size = UDim2.new(1, 0, 0, CAT_H), BackgroundColor3 = T.selected,
        BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 4,
        LayoutOrder = #self.categories + 1, Parent = self.catList,
    }, 10)
    local ico = icon(iconName or "box", {
        Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 8, 0.5, 0), ImageColor3 = T.faint, ZIndex = 6, Parent = btn,
    })
    local lbl = text({
        Text = uiName(name), Fit = true, TextSize = 14, TextColor3 = T.dim, AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 40, 0.5, 0), Size = UDim2.new(1, -85, 0, 25),
        ZIndex = 6, Parent = btn,
    })

    local chev = text({
        Text = "›", TextSize = 16, TextColor3 = T.faint, Font = FONT_REG,
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, -1),
        Size = UDim2.fromOffset(8, 18), TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 6, Parent = btn,
    })
    local count = text({
        Text = "", TextSize = 12, TextColor3 = T.faint, Font = FONT_REG,
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -23, 0.5, 0),
        Size = UDim2.fromOffset(24, 16), TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 6, Parent = btn,
    })

    cat.button, cat.iconImg, cat.label, cat.countLabel = btn, ico, lbl, count
    cat.chev = chev

    btn.MouseEnter:Connect(function()
        if BLOCKED.on then return end
        if self.activeCategory ~= cat then tw(btn, FAST, { BackgroundTransparency = 0.55 }) end
    end)
    btn.MouseLeave:Connect(function()
        if self.activeCategory ~= cat then tw(btn, FAST, { BackgroundTransparency = 1 }) end
    end)
    btn.MouseButton1Click:Connect(function()
        if BLOCKED.on then return end
        self:SelectCategory(cat)
    end)

    function cat:Section(name)
        local ui = self.ui
        ui._order = ui._order + 1
        local row = new("Frame", {
            Size = UDim2.new(1, 0, 0, MOBILE and 34 or 28), BackgroundTransparency = 1,
            LayoutOrder = ui._order, Visible = false, ZIndex = 4, Parent = ui.modList,
        })
        local lbl = text({
            Text = uiName(name), Font = FONT_BOLD, Fit = true, TextSize = 12, TextColor3 = T.sub,
            AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 22, 1, -6),
            Size = UDim2.new(1, -44, 0, 20), ZIndex = 5, Parent = row,
        })
        local rule = new("Frame", {
            AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -11),
            Size = UDim2.new(1, -44 - math.ceil(lbl.TextBounds.X), 0, 1),
            BackgroundColor3 = T.stroke, BackgroundTransparency = 0.45,
            BorderSizePixel = 0, ZIndex = 5, Parent = row,
        })
        fadeEnds(rule, false, 0.02, 0.16)
        local sec = { name = name, row = row, label = lbl, rule = rule, cat = cat, modules = {} }
        table.insert(ui.sections, sec)
        cat._section = sec
        ui:_captureBase(row)
        return sec
    end

    function cat:Module(opts) return self.ui:_module(self, opts) end

    function cat:Adopt(m)
        for _, e in ipairs(cat.modules) do if e == m then return m end end
        table.insert(cat.modules, m)
        m.categories = m.categories or {}
        table.insert(m.categories, cat)
        self.ui:_updateCounts()
        return m
    end
    function cat:Drop(m)
        for i = #cat.modules, 1, -1 do
            if cat.modules[i] == m then table.remove(cat.modules, i) end
        end
        for i = #(m.categories or {}), 1, -1 do
            if m.categories[i] == cat then table.remove(m.categories, i) end
        end
        self.ui:_updateCounts()
        return m
    end

    self:_captureBase(btn)
    table.insert(self.categories, cat)

    if name == "Favorites" then
        self.favCategory = cat
        btn.Visible = false
    end
    if not self._bootstrapped then
        self._bootstrapped = true

        task.defer(function()
            self:SetLayout(nil, false)
            if self.activeCategory then return end
            for _, c in ipairs(self.categories) do
                if c.button.Visible then self:SelectCategory(c) return end
            end
        end)
    end
    return cat
end

function MonoUI:_syncFavorites()
    local fav = self.favCategory
    if not fav then return end
    local any = #fav.modules > 0
    fav.button.Visible = any
    if not any and self.activeCategory == fav then
        for _, c in ipairs(self.categories) do
            if c ~= fav then self:SelectCategory(c) break end
        end
    end
    self:Refresh()
end

function MonoUI:SelectCategory(cat)
    if self.activeCategory == cat then return end
    local prev = self.activeCategory
    self.activeCategory = cat
    if prev then
        tw(prev.button, FAST, { BackgroundTransparency = 1 })
        tw(prev.label, FAST, { TextColor3 = T.dim })
        tw(prev.iconImg, FAST, { ImageColor3 = T.faint })
    end
    tw(cat.button, EASE, { BackgroundTransparency = 0 })
    tw(cat.label, EASE, { TextColor3 = T.onTrack })

    tw(cat.iconImg, EASE, { ImageColor3 = T.onTrack })
    self:Refresh(true)
end

function MonoUI:_module(cat, opts)
    opts = opts or {}
    local m = {
        name = opts.Name or "Module",
        desc = opts.Desc or "",
        bind = opts.Bind,
        state = opts.Default and true or false,
        callback = opts.Callback,
        settings = {},
        category = cat,
        action = opts.Action and true or false,
        hold = opts.Hold and true or false,
        info = opts.Info,
    }
    m.categories = { cat }

    self._order = self._order + 1
    local row = panel({
        Class = "ImageButton", Size = UDim2.new(1, 0, 0, ROW_H), BackgroundColor3 = T.panel,
        AutoButtonColor = false, LayoutOrder = self._order, ZIndex = 4, Parent = self.modList,
    }, 12)
    m.section = cat._section
    if m.section then table.insert(m.section.modules, m) end

    m.display = uiName(spaceName(m.name))
    local title = text({
        Text = m.display, Fit = true, TextSize = 16, Font = FONT_BOLD, TextColor3 = T.text,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(17, 21),
        Size = UDim2.new(1, -178, 0, 26), ZIndex = 6, Parent = row,
    })

    local desc = text({
        Text = m.desc, Fit = true, TextSize = 13, Font = FONT, TextColor3 = T.descText,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 17, 0.5, 13),
        Size = UDim2.new(1, -178, 0, 30), TextWrapped = true,
        ZIndex = 6, Parent = row,
    })

    local dots = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -math.floor(HIT / 2), 0.5, 0),
        Size = UDim2.fromOffset(HIT, HIT), BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, ZIndex = 7, Parent = row,
    })
    local dotsImg = icon("ellipsis-vertical", {
        Size = UDim2.fromOffset(GLYPH, GLYPH), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.faint, ZIndex = 8, Parent = dots,
    })

    local STAR_X  = HIT + 14
    local TRACK_X = STAR_X + HIT + 6
    local CHIP_X  = TRACK_X + TRACK_W + 10
    local star = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -STAR_X, 0.5, 0),
        Size = UDim2.fromOffset(HIT, HIT), BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, ZIndex = 7, Parent = row,
    })
    local starImg = icon("star", {
        Size = UDim2.fromOffset(GLYPH, GLYPH), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.faint, ZIndex = 8, Parent = star,
    })

    local track = panel({
        Class = "ImageButton", AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -TRACK_X, 0.5, 0), Size = UDim2.fromOffset(TRACK_W, TRACK_H),
        BackgroundColor3 = T.offTrack, AutoButtonColor = false, ZIndex = 7, Parent = row,
    }, math.floor(TRACK_H / 2))
    stroke(track, T.stroke, math.floor(TRACK_H / 2), 0.45)
    local knob = panel({
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, KNOB_PAD, 0.5, 0),
        Size = UDim2.fromOffset(KNOB_D, KNOB_D), BackgroundColor3 = T.offKnob, ZIndex = 8, Parent = track,
    }, math.floor(KNOB_D / 2))

    local chip = panel({
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -CHIP_X, 0.5, 0),
        Size = UDim2.fromOffset(CHIP_MIN, CHIP_H),
        BackgroundColor3 = T.inset, Visible = not MOBILE,
        ZIndex = 7, Parent = row,
    }, 6)
    local chipLbl = text({
        Text = "", Fit = true, TextSize = 12, Font = FONT_REG, TextColor3 = T.sub,
        Size = UDim2.fromScale(1, 1),
        TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8, Parent = chip,
    })
    local chipIcon = icon("keyboard", {
        Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.faint, ZIndex = 8, Parent = chip,
    })
    local function chipWidth(str)
        if not str or str == "" then return CHIP_MIN end
        local ok, sz = pcall(function()
            return TextService:GetTextSize(str, chipLbl.TextSize, chipLbl.Font, Vector2.new(1000, 100))
        end)
        local w = ok and sz.X or (#str * chipLbl.TextSize * 0.6)
        return math.max(CHIP_MIN, math.ceil(w) + CHIP_PAD * 2)
    end
    local chipBtn = new("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, ZIndex = 9, Parent = chip,
    })

    -- Длинные русские названия и горячие клавиши делят строку без наложений.
    local function arrangeRow()
        local compact = self.compact or self.showDesc == false
        local narrow = row.AbsoluteSize.X < 425
        local pad = narrow and 12 or 17
        local right = m.action and (STAR_X + HIT) or (TRACK_X + TRACK_W)
        if chip.Visible then right = (m.action and TRACK_X or CHIP_X) + chip.Size.X.Offset end
        local reserve = pad + right + 9
        local raised = narrow and not compact
        local y, dy = raised and 0 or 0.5, raised and 21 or 0
        for _, control in ipairs({star, dots, track, chip}) do
            local x = control.Position.X
            control.Position = UDim2.new(x.Scale, x.Offset, y, dy)
        end
        title.Size = UDim2.new(1,-reserve,0,raised and 34 or 26)
        title.Position = UDim2.new(0,pad,compact and 0.5 or 0,compact and 0 or 21)
        desc.Visible = not compact
        desc.Position = UDim2.new(0,pad,0.5,raised and 17 or 13)
        desc.Size = UDim2.new(1,raised and -2*pad or -reserve,0,raised and 34 or 30)
    end
    m._arrange = arrangeRow
    local lastW
    row:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        local w = row.AbsoluteSize.X
        if w ~= lastW then lastW = w; arrangeRow() end
    end)
    chip:GetPropertyChangedSignal("Visible"):Connect(arrangeRow)
    chip:GetPropertyChangedSignal("Size"):Connect(arrangeRow)
    arrangeRow()

    local function paint(animate)
        local ti = animate and EASE or TweenInfo.new(0)
        tw(title,  ti, { TextColor3 = m.state and T.onTrack or T.text })
        tw(desc,   ti, { TextColor3 = m.state and T.sub or T.descText })
        tw(track,  ti, { BackgroundColor3 = m.state and T.onTrack or T.offTrack })
        tw(knob,   ti, { BackgroundColor3 = m.state and contrastKnob(T.onTrack) or T.offKnob,
                         Position = UDim2.new(0, m.state and KNOB_ON or KNOB_PAD, 0.5, 0) })
    end
    paint(false)

    local function set(v, fire)
        v = v and true or false
        if m.state == v then return end
        m.state = v
        paint(true)
        cat.ui:_updateCounts()
        if fire and m.callback then task.spawn(m.callback, v) end
        if fire and self.onStateChanged then task.spawn(self.onStateChanged, m, v) end
    end

    if m.action then

        track.Visible = false
        chip.Position = UDim2.new(1, -TRACK_X, 0.5, 0)
        row.MouseButton1Click:Connect(function()
            tw(title, FAST, { TextColor3 = T.text })
            task.delay(0.16, function() tw(title, FAST, { TextColor3 = T.text }) end)
            if m.callback then task.spawn(m.callback, true) end
        end)
    else
        track.MouseButton1Click:Connect(function() set(not m.state, true) end)

        row.MouseButton1Click:Connect(function()
            if BLOCKED.on then return end
            set(not m.state, true)
        end)
    end
    row.MouseEnter:Connect(function()
        if BLOCKED.on then return end
        tw(row, FAST, { BackgroundColor3 = T.panelHover })
    end)
    row.MouseLeave:Connect(function() tw(row, FAST, { BackgroundColor3 = T.panel }) end)
    dots.MouseEnter:Connect(function()
        if BLOCKED.on then return end
        tw(dotsImg, FAST, { ImageColor3 = T.text })
    end)
    dots.MouseLeave:Connect(function() tw(dotsImg, FAST, { ImageColor3 = T.faint }) end)
    dots.MouseButton1Click:Connect(function() self:OpenDrawer(m) end)

    local function paintStar()
        tw(starImg, FAST, { ImageColor3 = m.favorite and T.star or T.faint })
    end
    star.MouseEnter:Connect(function()
        if BLOCKED.on then return end
        if not m.favorite then tw(starImg, FAST, { ImageColor3 = T.sub }) end
    end)
    star.MouseLeave:Connect(paintStar)
    star.MouseButton1Click:Connect(function() m:SetFavorite(not m.favorite) end)

    local function paintChip()
        local listening = self.listening == m
        local label = listening and "…" or keyLabel(m.bind)
        chipLbl.Text = label or ""
        chipIcon.Visible = label == nil
        chip.Size = UDim2.fromOffset(chipWidth(label), CHIP_H)
        tw(chipLbl, FAST, { TextColor3 = listening and T.star or T.sub })
    end
    chipBtn.MouseEnter:Connect(function()
        if self.listening ~= m and not m.bind then tw(chipIcon, FAST, { ImageColor3 = T.sub }) end
    end)
    chipBtn.MouseLeave:Connect(function()
        tw(chipIcon, FAST, { ImageColor3 = T.faint })
        paintChip()
    end)
    chipBtn.MouseButton1Click:Connect(function()
        if self.listening == m then self:_listen(nil) else self:_listen(m) end
    end)
    chipBtn.MouseButton2Click:Connect(function()
        if m._eatClear then m._eatClear = nil return end
        if self.listening == m then self:_listen(nil) return end
        if not m.bind then return end
        m:SetBind(nil)
    end)

    self:_captureBase(row)
    m.row, m.titleLbl, m.descLbl, m.chip, m.chipLbl = row, title, desc, chip, chipLbl
    m.starImg, m._paintChip, m._paintStar = starImg, paintChip, paintStar
    m._paint = paint
    function m:Get() return m.state end
    function m:Toggle(v)
        if v == nil then v = not m.state end
        set(v and true or false, true)
    end
    function m:SetDesc(t) m.desc = t; desc.Text = t end
    function m:SetBind(k)

        if k then
            for _, o in ipairs(self.ui and self.ui.allModules or {}) do
                if o ~= m and o.bind == k then o:SetBind(nil) end
            end
        end
        m.bind = k
        paintChip()
    end
    function m:SetFavorite(v)
        v = v and true or false
        if m.favorite == v then return end
        m.favorite = v
        local fav = cat.ui.favCategory
        if fav and fav ~= cat then
            if v then fav:Adopt(m) else fav:Drop(m) end
        end
        paintStar()
        cat.ui:_syncFavorites()
    end
    function m:Setting(cfg) table.insert(m.settings, cfg); return m end
    m.ui = self

    table.insert(cat.modules, m)
    table.insert(self.allModules, m)
    if opts.Favorite then task.defer(function() m:SetFavorite(true) end) end
    paintChip()
    self:_updateCounts()
    self:Refresh()
    return m
end

function MonoUI:_listen(m)
    local prev = self.listening
    self.listening = m
    if prev and prev._paintChip then prev._paintChip() end
    if m then
        if self.searchInput then self.searchInput:ReleaseFocus() end
        if m._paintChip then m._paintChip() end
    end
end

function MonoUI:_updateCounts()
    for _, cat in ipairs(self.categories) do
        local n = 0
        for _, m in ipairs(cat.modules) do if m.state and not m.action then n = n + 1 end end

        cat.countLabel.Text = n > 0 and tostring(n) or ""
    end
end

function MonoUI:Refresh(animate)
    local q = self.search
    local shown = 0

    for _, m in ipairs(self.allModules) do
        local match = (q == "")
            or m.name:lower():find(q, 1, true)
            or searchText(m.display or m.name):find(q, 1, true)
            or searchText(m.desc):find(q, 1, true)
        local inActive = false
        for _, c in ipairs(m.categories) do
            if c == self.activeCategory then inActive = true break end
        end
        local show = match and (q ~= "" or inActive)
        m.row.Visible = show and true or false
        if show then
            shown = shown + 1
            if animate then

                local idx = shown
                self:_setFade(m.row, 1)
                task.delay(math.min(idx, 6) * 0.014, function()
                    if m.row.Parent then self:_fade(m.row, 0, EASE) end
                end)
            end
        end
    end

    for _, sec in ipairs(self.sections) do
        local any = false
        for _, m in ipairs(sec.modules) do
            if m.row.Visible then any = true break end
        end
        sec.row.Visible = any
    end
end

local function baseOf(c, prop)
    local v = c:GetAttribute("_base_" .. prop)
    if v ~= nil then return v end
    recordBase(c)
    v = c:GetAttribute("_base_" .. prop)
    if v ~= nil then return v end
    local ok, cur = pcall(function() return c[prop] end)
    return (ok and type(cur) == "number") and cur or 0
end

local P_TEXT   = { "TextTransparency", "TextStrokeTransparency", "BackgroundTransparency" }
local P_IMAGE  = { "ImageTransparency", "BackgroundTransparency" }
local P_BUTTON = { "TextTransparency", "TextStrokeTransparency", "BackgroundTransparency" }
local P_SCROLL = { "BackgroundTransparency", "ScrollBarImageTransparency" }
local P_FRAME  = { "BackgroundTransparency" }
local P_STROKE = { "Transparency" }

local function propsFor(c)
    if c:IsA("ScrollingFrame") then return P_SCROLL end
    if c:IsA("TextButton") then return P_BUTTON end
    if c:IsA("TextLabel") or c:IsA("TextBox") then return P_TEXT end
    if c:IsA("ImageLabel") or c:IsA("ImageButton") then return P_IMAGE end
    if c:IsA("Frame") then return P_FRAME end
    if c:IsA("UIStroke") then return P_STROKE end
    return nil
end

local fadePlans = setmetatable({}, { __mode = "k" })

local function fadePlan(root)
    local plan = fadePlans[root]
    if plan then return plan end

    plan = {}
    local n = 1
    plan[1] = { root, "BackgroundTransparency", baseOf(root, "BackgroundTransparency") }
    if root:IsA("ImageLabel") or root:IsA("ImageButton") then
        n = 2
        plan[2] = { root, "ImageTransparency", baseOf(root, "ImageTransparency") }
    end
    for _, c in ipairs(root:GetDescendants()) do
        local props = propsFor(c)
        if props then
            for i = 1, #props do
                n = n + 1
                plan[n] = { c, props[i], baseOf(c, props[i]) }
            end
        end
    end

    fadePlans[root] = plan

    local conns
    local function invalidate()
        fadePlans[root] = nil
        if conns then
            for i = 1, #conns do pcall(function() conns[i]:Disconnect() end) end
            conns = nil
        end
    end
    conns = {
        root.DescendantAdded:Connect(invalidate),
        root.DescendantRemoving:Connect(invalidate),
    }
    return plan
end

local function eachFadeTarget(root, alpha, apply)
    local plan = fadePlan(root)
    for i = 1, #plan do
        local e = plan[i]
        local base = e[3]
        apply(e[1], e[2], base + (1 - base) * alpha)
    end
end

function MonoUI:_captureBase(root)
    eachFadeTarget(root, 0, function() end)
end

function MonoUI:_setFade(root, alpha)
    eachFadeTarget(root, alpha, function(inst, prop, value) inst[prop] = value end)
end

function MonoUI:_fade(root, alpha, ti)
    ti = ti or EASE
    eachFadeTarget(root, alpha, function(inst, prop, value)
        if root == self.side and prop == "BackgroundTransparency" and self.activeCategory
            and inst == self.activeCategory.button then value = alpha end
        tw(inst, ti, { [prop] = value })
    end)
end

function MonoUI:OpenDrawer(m)
    self.drawerTitle.Text = m and (m.display or m.name) or "Настройки"
    for _, c in ipairs(self.drawerBody:GetChildren()) do
        if not c:IsA("UIListLayout") then c:Destroy() end
    end
    if m and (m.info or m.desc) ~= nil and (m.info or m.desc) ~= "" then
        local txt = m.info or m.desc
        local width = self.drawerBody.AbsoluteSize.X
        if width < 1 then width = 272 end
        local size = math.floor(13 * TEXT_SCALE + 0.5)
        local ok, sz = pcall(function()
            return TextService:GetTextSize(txt, size, FONT_REG, Vector2.new(width - 20, 10000))
        end)
        local h = ok and math.ceil(sz.Y)+4 or 34
        local row = new("Frame", {
            Size = UDim2.new(1, 0, 0, h + 8), BackgroundTransparency = 1,
            LayoutOrder = -1, ZIndex = 22, Parent = self.drawerBody,
        })
        text({
            Text = txt, TextSize = 13, Font = FONT_REG, TextColor3 = T.descText,
            Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(width - 20, h),
            TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
            ZIndex = 23, Parent = row,
        })
    end
    if m then
        if #m.settings == 0 and not (m.info or m.desc) then
            text({
                Text = "У модуля нет дополнительных настроек.", TextSize = 12, Font = FONT_REG,
                TextColor3 = T.faint, Size = UDim2.new(1, 0, 0, 20), ZIndex = 22, Parent = self.drawerBody,
            })
        end
        for _, s in ipairs(m.settings) do self:_setting(s) end
    else
        for _, s in ipairs(self.uiSettings or {}) do self:_setting(s) end
    end
    self.drawerBody.ScrollingEnabled = true
    self.drawer.Position = UDim2.new(1, 0, 0, 0)
    self.drawer.Visible = true
    self.modalOpen = true
    BLOCKED.on = true
    self:_freezeScroll(true)
    self.scrim.Visible = true
    self.scrim.BackgroundTransparency = 1
    tw(self.scrim, OPEN, { BackgroundTransparency = 0.45 })

    self:_setFade(self.drawer, 1)
    self:_fade(self.drawer, 0, OPEN)
end

function MonoUI:CloseDrawer()

    self.modalOpen = false
    BLOCKED.on = false
    self.drawerBody.ScrollingEnabled = true
    self:_freezeScroll(false)
    self:_fade(self.drawer, 1, CLOSE)
    tw(self.scrim, CLOSE, { BackgroundTransparency = 1 })
    task.delay(0.24, function()
        if self.drawer.BackgroundTransparency >= 0.99 then
            self.drawer.Visible = false
            self.scrim.Visible = false
        end
    end)
end

function MonoUI:_freezeScroll(on)
    for i = 1, #SCROLLERS do
        local e = SCROLLERS[i]
        if e.sf.Parent and e.sf ~= self.drawerBody then
            e.frozen = on or nil
            if on then e.vel = 0 end
            e.sf.ScrollingEnabled = not on
        end
    end
end

function MonoUI:SetSmoothScroll(on)
    SMOOTH.scroll = on and true or false
    for i = 1, #SCROLLERS do
        local e = SCROLLERS[i]
        if e.sf.Parent then
            e.vel = 0
            e.sf.ScrollingEnabled = not e.frozen
        end
    end
end

function MonoUI:SetSmoothDrag(on)
    SMOOTH.drag = on and true or false
    if not SMOOTH.drag then self._dragGoal = nil end
end

function MonoUI:Confirm(cfg)
    cfg = cfg or {}
    if self._confirmOpen then return end
    self._confirmOpen = true

    local W = math.min(MOBILE and 380 or 368, math.max(290, self.gui.AbsoluteSize.X - 20))
    local innerW = W - 36
    local bodyText = cfg.Body or ""
    local bs = math.floor(13 * TEXT_SCALE + 0.5)
    local okB, bz = pcall(function()
        return TextService:GetTextSize(bodyText, bs, FONT_REG, Vector2.new(innerW, 10000))
    end)
    local bh = math.max(okB and math.ceil(bz.Y)+4 or 40, 18)
    local H = 46 + bh + 22 + 34 + 18

    local host = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        ZIndex = 70, Parent = self.gui })
    local shade = new("TextButton", { Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 70, Parent = host })
    local card = panel({ AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(W, H), BackgroundColor3 = T.panel, ZIndex = 71, Parent = host }, 12)
    stroke(card, T.strokeSoft, 12, 0.25)
    text({ Text = cfg.Title or "Подтвердить действие?", Font = FONT_BOLD, Fit = true, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(18, 18), Size = UDim2.fromOffset(innerW, 20), ZIndex = 72, Parent = card })
    text({ Text = bodyText, TextSize = 13, Font = FONT_REG, TextColor3 = T.descText,
        Position = UDim2.fromOffset(18, 46), Size = UDim2.fromOffset(innerW, bh),
        TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 72, Parent = card })

    local function mk(label, xOff, w, danger)
        local idle = danger and Color3.fromRGB(196, 62, 62) or T.inset
        local hot  = danger and Color3.fromRGB(224, 78, 78) or T.panelHover
        local lit  = danger and Color3.fromRGB(255, 255, 255) or T.sub
        local b = panel({ Class = "TextButton", AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, xOff, 1, -18), Size = UDim2.fromOffset(w, 34),
            BackgroundColor3 = idle, AutoButtonColor = false, ZIndex = 72, Parent = card }, 8)
        local l = text({ Text = label, Fit = true, TextSize = 13, TextColor3 = lit, Size = UDim2.fromScale(1, 1),
            TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 73, Parent = b })
        b.MouseEnter:Connect(function()
            tw(b, FAST, { BackgroundColor3 = hot })
            tw(l, FAST, { TextColor3 = danger and Color3.fromRGB(255, 255, 255) or T.text })
        end)
        b.MouseLeave:Connect(function()
            tw(b, FAST, { BackgroundColor3 = idle })
            tw(l, FAST, { TextColor3 = lit })
        end)
        return b
    end
    local yesBtn = mk(cfg.ConfirmText or "Подтвердить", -18, 122, true)
    local noBtn  = mk(cfg.CancelText or "Отмена", -150, 112, false)

    self:_captureBase(host)
    self:_setFade(host, 1)
    self:_fade(host, 0, OPEN)
    tw(shade, OPEN, { BackgroundTransparency = 0.5 })
    card.Size = UDim2.fromOffset(math.floor(W * 0.93), math.floor(H * 0.93))
    tw(card, OPEN, { Size = UDim2.fromOffset(W, H) })
    local wasBlocked = BLOCKED.on
    BLOCKED.on = true

    local done = false
    local function close(run)
        if done then return end
        done = true
        BLOCKED.on = wasBlocked
        self._confirmOpen = false
        self:_fade(host, 1, CLOSE)
        tw(shade, CLOSE, { BackgroundTransparency = 1 })
        tw(card, CLOSE, { Size = UDim2.fromOffset(math.floor(W * 0.93), math.floor(H * 0.93)) })
        task.delay(0.26, function()
            pcall(function() host:Destroy() end)
            if run then task.spawn(run) end
        end)
    end
    yesBtn.MouseButton1Click:Connect(function() close(cfg.OnConfirm) end)
    noBtn.MouseButton1Click:Connect(function() close(cfg.OnCancel) end)
    shade.MouseButton1Click:Connect(function() close(cfg.OnCancel) end)
end

function MonoUI:Reload()
    if self._reloading then return end
    self._reloading = true

    if self.refreshImg then
        self.refreshImg.Rotation = 0
        tw(self.refreshImg, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            { Rotation = 360 })
    end
    local name = self.activeTab and self.activeTab.name or "Modules"
    local onModules = name == "Modules"
    local page = self._activePage

    if onModules then
        if self.searchInput then self.searchInput.Text = "" end
        self.search = ""
        self:_fade(self.side, 1, FAST)
        self:_fade(self.content, 1, FAST)
    elseif page then
        self:_fade(page, 1, FAST)
    end

    task.delay(0.10, function()
        if onModules then
            self:_updateCounts()
            self:_syncFavorites()
            self:Refresh(false)
        elseif name == "Players"  and self._rebuildPlayers  then self._rebuildPlayers()
        elseif name == "Server"   and self._refreshServer   then self._refreshServer()
        elseif name == "Configs"  and self._refreshConfigs  then self._refreshConfigs()
        elseif name == "Settings" and self._refreshSettings then self._refreshSettings()
        end

        if onModules then
            self:_fade(self.side, 0, OPEN)
            self:_fade(self.content, 0, OPEN)
        elseif page then
            self:_setFade(page, 1)
            self:_fade(page, 0, OPEN)
        end
        task.delay(0.3, function() self._reloading = false end)
    end)
end

function MonoUI:_buildNotifications()
    self.notifyHost = new("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -18, 1, -18),
        Size = UDim2.fromOffset(math.min(344, math.max(270, self.gui.AbsoluteSize.X - 32)), 1),
        BackgroundTransparency = 1, ZIndex = 40, Parent = self.gui,
    })
    new("UIListLayout", {
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8), Parent = self.notifyHost,
    })
    self.notifySeq = 0
end

function MonoUI:Notify(cfg)
    cfg = cfg or {}
    if not self.notifyHost then return end
    self.notifySeq = self.notifySeq + 1

    local PAD_X, PAD_T, PAD_B, TITLE_H, GAP = 14, 12, 12, 22, 4
    local hostW = self.notifyHost.AbsoluteSize.X
    if hostW < 1 then hostW = 312 end
    local innerW = hostW - PAD_X * 2

    local bodySize  = math.floor(13 * TEXT_SCALE + 0.5)
    local bodyH = 0
    if cfg.Content and cfg.Content ~= "" then
        local ok, sz = pcall(function()
            return TextService:GetTextSize(cfg.Content, bodySize, FONT_REG, Vector2.new(innerW, 10000))
        end)
        bodyH = ok and math.ceil(sz.Y)+3 or bodySize + 2
    end
    local BAR_H, BAR_GAP = 3, 7
    local cardH = PAD_T + TITLE_H + (bodyH > 0 and (GAP + bodyH) or 0) + PAD_B + BAR_H + BAR_GAP

    local card = panel({
        Size = UDim2.fromOffset(hostW, cardH), BackgroundColor3 = T.panel,
        ClipsDescendants = true,
        LayoutOrder = self.notifySeq, ZIndex = 41, Parent = self.notifyHost,
    }, 8)
    stroke(card, T.strokeSoft, 8, 0.35)

    local title = text({
        Text = cfg.Title or "Уведомление", Font = FONT_BOLD, Fit = true, TextSize = 14, TextColor3 = T.text,
        Position = UDim2.fromOffset(PAD_X, PAD_T), Size = UDim2.fromOffset(innerW, TITLE_H),
        ZIndex = 42, Parent = card,
    })
    local body
    if bodyH > 0 then
        body = text({
            Text = cfg.Content, TextSize = 13, Font = FONT_REG, TextColor3 = T.descText,
            Position = UDim2.fromOffset(PAD_X, PAD_T + TITLE_H + GAP),
            Size = UDim2.fromOffset(innerW, bodyH), TextWrapped = true,
            TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 42, Parent = card,
        })
    end

    local barTrack = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -BAR_GAP),
        Size = UDim2.new(1, -PAD_X * 2, 0, BAR_H),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.45,
        BorderSizePixel = 0, ZIndex = 42, Parent = card,
    })
    new("UICorner", { CornerRadius = UDim.new(1, 0), Parent = barTrack })
    local barFill = new("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = cfg.Color or T.onTrack,
        BorderSizePixel = 0, ZIndex = 43, Parent = barTrack,
    })
    new("UICorner", { CornerRadius = UDim.new(1, 0), Parent = barFill })

    self:_captureBase(card)
    self:_setFade(card, 1)
    self:_fade(card, 0, OPEN)

    local handle, closed = {}, false
    function handle:Close()
        if closed then return end
        closed = true
        local ui = handle._ui
        ui:_fade(card, 1, CLOSE)
        task.delay(0.26, function() pcall(function() card:Destroy() end) end)
    end
    handle._ui = self
    function handle:SetContent(t) if body then body.Text = tostring(t) end end
    function handle:SetTitle(t) title.Text = tostring(t) end

    local dur = cfg.Duration
    if dur == 0 then
        barTrack.Visible = false
    else
        dur = dur or 3
        tw(barFill, TweenInfo.new(dur, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 1) })
        task.delay(dur, function() handle:Close() end)
    end
    return handle
end

function MonoUI:_buildTour()
    local host = new("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Visible = false, ZIndex = 60, Parent = self.gui,
    })
    local shade = new("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        BorderSizePixel = 0, ZIndex = 60, Parent = host,
    })
    local ring = new("Frame", {
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 61, Parent = host,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 10), Parent = ring })
    local ringEdge = new("UIStroke", {
        Color = T.onTrack, Thickness = 2, Transparency = 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = ring,
    })

    local CARD_W = math.min(342, math.max(282, self.gui.AbsoluteSize.X - 24))
    local card = panel({
        Size = UDim2.fromOffset(CARD_W, 150), BackgroundColor3 = T.panel,
        ZIndex = 62, Parent = host,
    }, 10)
    stroke(card, T.strokeSoft, 10, 0.3)
    local step = text({
        Text = "", TextSize = 11, Font = FONT_REG, TextColor3 = T.faint,
        Position = UDim2.fromOffset(16, 13), Size = UDim2.fromOffset(120, 14),
        ZIndex = 63, Parent = card,
    })
    local title = text({
        Text = "", Font = FONT_BOLD, Fit = true, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(16, 30), Size = UDim2.fromOffset(CARD_W - 32, 20),
        ZIndex = 63, Parent = card,
    })
    local body = text({
        Text = "", TextSize = 13, Font = FONT_REG, TextColor3 = T.descText,
        Position = UDim2.fromOffset(16, 54), Size = UDim2.fromOffset(CARD_W - 32, 60),
        TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
        ZIndex = 63, Parent = card,
    })
    local function mkBtn(label, x, w, primary)
        local b = panel({
            Class = "TextButton", AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, x, 1, -14), Size = UDim2.fromOffset(w, 30),
            BackgroundColor3 = primary and T.onTrack or T.inset,
            AutoButtonColor = false, ZIndex = 63, Parent = card,
        }, 7)
        local l = text({
            Text = label, Fit = true, TextSize = 13, TextColor3 = primary and contrastKnob(T.onTrack) or T.sub,
            Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 64, Parent = b,
        })
        b.MouseEnter:Connect(function()
            if not primary then tw(b, FAST, { BackgroundColor3 = T.panelHover }) end
            tw(l, FAST, { TextColor3 = primary and contrastKnob(T.onTrack) or T.text })
        end)
        b.MouseLeave:Connect(function()
            if not primary then tw(b, FAST, { BackgroundColor3 = T.inset }) end
            tw(l, FAST, { TextColor3 = primary and contrastKnob(T.onTrack) or T.sub })
        end)
        return b, l
    end
    local nextBtn, nextLbl = mkBtn("Далее", -14, 84, true)
    local skipBtn = mkBtn("Пропустить", -106, 116, false)

    self.tour = {
        host = host, shade = shade, ring = ring, ringEdge = ringEdge, card = card,
        step = step, title = title, body = body, cardW = CARD_W,
        nextBtn = nextBtn, nextLbl = nextLbl, skipBtn = skipBtn,
        steps = {}, index = 0,
    }
    self:_captureBase(host)

    nextBtn.MouseButton1Click:Connect(function() self:_tourNext() end)
    skipBtn.MouseButton1Click:Connect(function() self:EndTour() end)
    shade.MouseButton1Click:Connect(function() self:_tourNext() end)
end

function MonoUI:AddTourStep(cfg)
    if not self.tour then return end
    table.insert(self.tour.steps, cfg)
end

function MonoUI:_tourPlace(target)
    local t = self.tour
    t.target = target
    local pad = 2
    if typeof(target) == "Instance" and target:IsA("GuiObject") then
        local rp = self.root.AbsolutePosition
        local ap, as = target.AbsolutePosition, target.AbsoluteSize
        local px = ap.X - rp.X + self.root.Position.X.Offset - pad
        local py = ap.Y - rp.Y + self.root.Position.Y.Offset - pad
        local sx, sy = as.X + pad * 2, as.Y + pad * 2
        if t.ring.Visible then
            tw(t.ring, EASE, { Position = UDim2.fromOffset(px, py), Size = UDim2.fromOffset(sx, sy) })
        else
            t.ring.Position = UDim2.fromOffset(px, py)
            t.ring.Size = UDim2.fromOffset(sx, sy)
            t.ring.Visible = true
        end

        local space = self.gui.AbsoluteSize
        local cw, ch = t.card.AbsoluteSize.X, t.card.AbsoluteSize.Y
        local x = ap.X - rp.X + self.root.Position.X.Offset + as.X / 2 - cw / 2
        local y = ap.Y - rp.Y + self.root.Position.Y.Offset + as.Y + pad + 12
        if y + ch > space.Y - 16 then
            y = ap.Y - rp.Y + self.root.Position.Y.Offset - ch - pad - 12
        end
        x = math.clamp(math.floor(x), 16, math.max(16, space.X - cw - 16))
        y = math.clamp(math.floor(y), 16, math.max(16, space.Y - ch - 16))
        tw(t.card, EASE, { Position = UDim2.fromOffset(x, y) })
    else
        t.ring.Visible = false
        local space = self.gui.AbsoluteSize
        tw(t.card, EASE, {
            Position = UDim2.fromOffset(
                math.floor((space.X - t.card.AbsoluteSize.X) / 2),
                math.floor((space.Y - t.card.AbsoluteSize.Y) / 2)),
        })
    end
end

function MonoUI:_sizeTourCard()
    local t = self.tour
    t.cardW = math.clamp(self.gui.AbsoluteSize.X - 32, 240, 342)
    t.title.Size = UDim2.fromOffset(t.cardW - 32, 20)
    local innerW = t.cardW - 32
    local bodySize = t.body.TextSize
    local okB, bz = pcall(function()
        return TextService:GetTextSize(t.body.Text, bodySize, t.body.Font, Vector2.new(innerW, 10000))
    end)
    local bh = math.max(okB and math.ceil(bz.Y)+4 or 60, 18)
    t.body.Size = UDim2.fromOffset(innerW, bh)
    t.card.Size = UDim2.fromOffset(t.cardW, bh + 114)
end

function MonoUI:_tourNext()
    local t = self.tour
    if not t or not t.host.Visible then return end
    t.index = t.index + 1
    local s = t.steps[t.index]
    if not s then return self:EndTour() end

    if s.Before then pcall(s.Before, self) end

    t.step.Text = ("Шаг %d из %d"):format(t.index, #t.steps)
    t.title.Text = s.Title or ""
    t.nextLbl.Text = (t.index >= #t.steps) and "Готово" or "Далее"

    t.body.Text = s.Body or ""
    self:_sizeTourCard()

    local rawTarget = s.Target
    local myIndex = t.index
    task.spawn(function()
        RunService.Heartbeat:Wait()
        RunService.Heartbeat:Wait()
        if t.index ~= myIndex or not t.host.Visible then return end
        local target = rawTarget
        if typeof(target) == "function" then
            local ok, r = pcall(target, self)
            target = ok and r or nil
        end
        self:_tourPlace(target)
    end)
end

function MonoUI:StartTour()
    local t = self.tour
    if not t or #t.steps == 0 then return end
    t.index = 0
    t.ring.Visible = false
    t.host.Visible = true
    BLOCKED.on = true
    self:_setFade(t.host, 1)
    self:_fade(t.host, 0, OPEN)
    tw(t.shade, OPEN, { BackgroundTransparency = 0.55 })
    self:_tourNext()
end

function MonoUI:EndTour()
    local t = self.tour
    if not t or not t.host.Visible then return end
    BLOCKED.on = false
    self:_fade(t.host, 1, CLOSE)
    tw(t.shade, CLOSE, { BackgroundTransparency = 1 })
    task.delay(0.26, function() t.host.Visible = false end)
    if self.onTourEnd then pcall(self.onTourEnd) end
end

function MonoUI:_buildBadge()
    local side = MOBILE and 52 or 46
    self.badge = panel({
        Class = "ImageButton", Image = "", BackgroundTransparency = 1,
        Size = UDim2.fromOffset(side,side), Visible = false, ZIndex = 30, Parent = self.gui,
    }, 15)
    local tile = chileMark(self.badge, side)
    local edge = tile:FindFirstChildOfClass("UIStroke")
    self.badge.MouseEnter:Connect(function() tw(edge, FAST, {Color = T.mint}) end)
    self.badge.MouseLeave:Connect(function() tw(edge, FAST, {Color = Color3.fromRGB(79,152,164)}) end)

    local downAt, moved = nil, false
    self.badge.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            downAt, moved = i.Position, false
        end
    end)
    self.badge.InputChanged:Connect(function(i)
        if downAt and (i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch) then
            if math.abs(i.Position.X - downAt.X) > 3 or math.abs(i.Position.Y - downAt.Y) > 3 then
                moved, self._badgeMoved = true, true
            end
        end
    end)
    self.badge.MouseButton1Click:Connect(function()
        local wasDrag = moved
        downAt, moved = nil, false
        if not wasDrag then self:Restore() end
    end)
    self:_drag(self.badge, self.badge)
end

function MonoUI:_clampToScreen(x, y, w, h)
    local M = 8
    local space = self.gui.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    return UDim2.fromOffset(
        math.clamp(math.floor(x), M, math.max(M, space.X - w - M)),
        math.clamp(math.floor(y), inset.Y + M, math.max(inset.Y + M, space.Y - h - M)))
end

function MonoUI:Present()
    if self._presented or self._destroyed then return end
    self._presented = true
    self.root.GroupTransparency = 1
    tw(self.root, OPEN, { GroupTransparency = 0 })
    if self.rootStroke then
        tw(self.rootStroke, OPEN, { Transparency = baseOf(self.rootStroke, "Transparency") })
    end
end

function MonoUI:Minimize()
    if self.minimized then return end
    self.minimized = true
    if self.drawer.Visible then self:CloseDrawer() end
    if not self._badgeMoved then
        local rp, rs, bs = self.root.Position, self.root.AbsoluteSize, self.badge.AbsoluteSize
        self.badge.Position = self:_clampToScreen(
            rp.X.Offset + math.floor(rs.X / 2) - math.floor(bs.X / 2),
            rp.Y.Offset + math.floor(rs.Y / 2) - math.floor(bs.Y / 2), bs.X, bs.Y)
    end
    tw(self.root, WIN_FADE, { GroupTransparency = 1 })
    if self.rootStroke then tw(self.rootStroke, WIN_FADE, { Transparency = 1 }) end
    task.delay(0.06, function()
        if not self.minimized then return end
        self.badge.Visible = true
        self:_setFade(self.badge, 1)
        self:_fade(self.badge, 0, WIN_FADE)
    end)
    task.delay(0.26, function()
        if not self.minimized then return end
        self.root.Visible = false
    end)
end

function MonoUI:Restore()
    if not self.minimized then return end
    self.minimized = false
    if self.fullscreen then
        local space   = self.gui.AbsoluteSize
        local inset   = GuiService:GetGuiInset()
        local usableY = space.Y - inset.Y
        local M = MOBILE and 6 or 18
        self.root.Size = UDim2.fromOffset(space.X - M * 2, usableY - M * 2)
        self.root.Position = UDim2.fromOffset(M, inset.Y + M)
    else
        local bp, bs, rs = self.badge.Position, self.badge.AbsoluteSize, self.root.AbsoluteSize
        self.root.Position = self:_clampToScreen(
            bp.X.Offset + math.floor(bs.X / 2) - math.floor(rs.X / 2),
            bp.Y.Offset + math.floor(bs.Y / 2) - math.floor(rs.Y / 2), rs.X, rs.Y)
    end
    self:_fade(self.badge, 1, WIN_FADE)
    task.delay(0.24, function()
        if self.minimized then return end
        self.badge.Visible = false
    end)
    self.root.Visible = true
    self.root.GroupTransparency = 1
    tw(self.root, WIN_FADE, { GroupTransparency = 0 })
    if self.rootStroke then
        self.rootStroke.Transparency = 1
        tw(self.rootStroke, WIN_FADE, { Transparency = baseOf(self.rootStroke, "Transparency") })
    end
end

function MonoUI:ToggleFullscreen()
    local M = MOBILE and 6 or 18
    if self.fullscreen then
        self.fullscreen = false
        local ps = self._preSize
        local w = ps.X.Offset > 0 and ps.X.Offset or self.root.AbsoluteSize.X
        local h = ps.Y.Offset > 0 and ps.Y.Offset or self.root.AbsoluteSize.Y
        tw(self.root, EASE, {
            Size = ps,
            Position = self:_clampToScreen(self._prePos.X.Offset, self._prePos.Y.Offset, w, h),
        })
        setIcon(self.fullImg, "maximize")
        self.fullImg:SetAttribute("Active", false)
        tw(self.fullImg, FAST, { ImageColor3 = T.dim })
    else
        self.fullscreen = true
        self._preSize, self._prePos = self.root.Size, self.root.Position
        local space   = self.gui.AbsoluteSize
        local inset   = GuiService:GetGuiInset()
        local usableY = space.Y - inset.Y

        tw(self.root, EASE, {
            Size = UDim2.fromOffset(space.X - M * 2, usableY - M * 2),
            Position = UDim2.fromOffset(M, inset.Y + M),
        })
        setIcon(self.fullImg, "minimize")
        self.fullImg:SetAttribute("Active", true)
        tw(self.fullImg, FAST, { ImageColor3 = T.star })
    end
    task.delay(0.27, function() self:SetLayout(nil, false) end)
end

function MonoUI:Destroy()
    if self._destroyed then return end
    self._destroyed = true

    for _, m in ipairs(self.allModules) do
        if not m.action and m.state then pcall(function() m:Toggle(false) end) end
    end

    if self._releaseWheel then pcall(self._releaseWheel) end
    local OUT = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    local rs = self.root.AbsoluteSize
    local rx, ry = self.root.Position.X.Offset, self.root.Position.Y.Offset
    local sx, sy = math.floor(rs.X * 0.9), math.floor(rs.Y * 0.9)
    tw(self.root, OUT, {
        GroupTransparency = 1,
        Size = UDim2.fromOffset(sx, sy),
        Position = UDim2.fromOffset(rx + math.floor((rs.X - sx) / 2), ry + math.floor((rs.Y - sy) / 2)),
    })
    if self.rootStroke then tw(self.rootStroke, OUT, { Transparency = 1 }) end
    if self.badge then self:_fade(self.badge, 1, CLOSE) end

    task.delay(0.36, function()
        if self._releaseWheel then pcall(self._releaseWheel) end
        if getgenv and getgenv().MONOUI_CLEANUP then pcall(getgenv().MONOUI_CLEANUP) end
        if getgenv then
            getgenv().MONOUI_CLEANUP = nil
            getgenv().MONOUI = nil
        end
        pcall(function() self.gui:Destroy() end)
        if getgenv then getgenv().__mono_gui = nil end
        if self.onDestroy then pcall(self.onDestroy) end
    end)
end

function MonoUI:SetLayout(opts, animate)
    opts = opts or {}
    self.layout = self.layout or { side = "Left", search = "Top" }
    if opts.side   then self.layout.side   = opts.side end
    if opts.search then self.layout.search = opts.search end

    local function clean(props)
        local t = {}
        for k, v in pairs(props) do if k ~= "__fast" then t[k] = v end end
        return t
    end
    local put = animate
        and function(o, props) tw(o, props.__fast and FAST or EASE, clean(props)) end
        or  function(o, props) for k, v in pairs(clean(props)) do o[k] = v end end

    local L, TB, SW = self.layout, self.TOPBAR_H, self.SIDE_W

    local BOTTOM_H, PAD, GUTTER = 62, 13, 12
    local short = MOBILE and self.root.AbsoluteSize.Y < 405 and self.root.AbsoluteSize.X >= 510
    local bottom = not short and (L.side == "Bottom" or self.root.AbsoluteSize.X < 560)
    local right  = not bottom and L.side == "Right"
    local w      = self._sideShown == false and 0 or SW
    local sideSearch = short and w > 0 and L.search == "Top"

    if bottom then
        put(self.side, { Position = UDim2.new(0, 0, 1, -BOTTOM_H), Size = UDim2.new(1, 0, 0, BOTTOM_H) })
    else
        put(self.side, {
            Position = UDim2.fromOffset(right and (self.root.AbsoluteSize.X - w) or 0, TB + PAD),
            Size = UDim2.new(0, w, 1, -TB - PAD), __fast = not self._sideShown })
    end

    local layout = self.catList:FindFirstChildWhichIsA("UIListLayout")
    layout.FillDirection = bottom and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
    self.catList.AutomaticCanvasSize = bottom and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
    self.catList.ScrollingDirection = bottom and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
    local ce = scrollerEntry(self.catList)
    if ce and ce.horizontal ~= (bottom or nil) then
        ce.horizontal = bottom or nil
        ce.vel = 0
        self.catList.CanvasPosition = Vector2.new(0, 0)
    end
    self.catHeader.Visible = not bottom and not sideSearch
    if bottom then
        self.catList.Position = UDim2.fromOffset(8, 10)
        self.catList.Size     = UDim2.new(1, -16, 0, CAT_H)
    else
        local start = sideSearch and (SEARCH_H + 9) or 42
        self.catList.Position = UDim2.fromOffset(8, start)
        self.catList.Size     = UDim2.new(0, SW - 16, 1, -start - 12)
    end
    local chipWidth = math.clamp(math.floor((self.root.AbsoluteSize.X - 23) / 2), 132, 159)
    for _, c in ipairs(self.categories) do
        c.button.Size = bottom and UDim2.fromOffset(chipWidth, CAT_H) or UDim2.new(1, 0, 0, CAT_H)
        c.chev.Visible = not bottom
        c.label.Position = UDim2.new(0, bottom and 34 or 40, 0.5, 0)
        c.label.Size = UDim2.new(1, bottom and -62 or -85, 0, 25)
        c.countLabel.Position = UDim2.new(1, bottom and -6 or -23, 0.5, 0)
    end

    local cx = (bottom or right) and 16 or (w + GUTTER)
    put(self.content, {
        Position = UDim2.fromOffset(cx, TB + PAD),
        Size = UDim2.new(1, bottom and -32 or (-w - GUTTER - 16), 1,
            -TB - PAD - 14 - (bottom and BOTTOM_H or 0)),
        __fast = not self._sideShown })

    self.searchInput.PlaceholderText = sideSearch and "Поиск…" or "Найти функцию…"
    self.searchBox.Size = sideSearch and UDim2.fromOffset(SW - 16, SEARCH_H) or UDim2.new(1, -8, 0, SEARCH_H)
    if sideSearch then
        local sx = right and (self.root.AbsoluteSize.X - SW) or 0
        put(self.searchBox, { Position = UDim2.fromOffset(sx + 8 - cx, 0) })
        put(self.modList, { Position = UDim2.fromOffset(0, 0) })
    elseif L.search == "Bottom" then
        put(self.searchBox, { Position = UDim2.new(0, 0, 1, -SEARCH_H) })
        put(self.modList,   { Position = UDim2.fromOffset(0, 0) })
    else
        put(self.searchBox, { Position = UDim2.fromOffset(0, 0) })
        put(self.modList,   { Position = UDim2.fromOffset(0, SEARCH_H + 12) })
    end
    put(self.modList, { Size = UDim2.new(1, 0, 1, sideSearch and 0 or -SEARCH_H - 12) })

    local grad = self.dividerLine:FindFirstChildWhichIsA("UIGradient")
    if bottom then
        self.dividerLine.Position = UDim2.new(0, 0, 1, -BOTTOM_H)
        self.dividerLine.Size = UDim2.new(1, 0, 0, 1)
        if grad then grad.Rotation = 0 end
    else
        self.dividerLine.Position = UDim2.fromOffset(right and (self.root.AbsoluteSize.X - w) or w, TB + 1)
        self.dividerLine.Size = UDim2.new(0, 1, 1, -TB - 1)
        if grad then grad.Rotation = 90 end
    end
    local onModules = (not self.activeTab) or self.activeTab.name == "Modules"
    self:_setDivider(onModules and (bottom or (self._sideShown ~= false)), animate)
    self.edgeStrip.Position = UDim2.fromOffset(right and (self.root.AbsoluteSize.X - 16) or 0, TB + PAD)

    self.drawer.Size = UDim2.new(0, math.min(self.root.AbsoluteSize.X, 358), 1, 0)
    self._layoutHeader()
end

function MonoUI:_setDivider(shown, animate)
    local line = self.dividerLine
    if not line then return end
    if shown then line.Visible = true end
    if animate then
        tw(line, shown and OPEN or FAST, { BackgroundTransparency = shown and 0.35 or 1 })
        if not shown then
            task.delay(0.16, function()
                if line.BackgroundTransparency >= 0.99 then line.Visible = false end
            end)
        end
    else
        line.BackgroundTransparency = shown and 0.35 or 1
        line.Visible = shown
    end
end

function MonoUI:_setSidebar(shown, animate)
    if self._sideShown == shown then return end
    self._sideShown = shown
    local onModules = (not self.activeTab) or self.activeTab.name == "Modules"
    if shown and onModules then self.side.Visible = true end
    self:_fade(self.side, shown and 0 or 1, animate and (shown and OPEN or FAST) or TweenInfo.new(0))
    self:SetLayout(nil, animate)
end

function MonoUI:SetCompact(v)
    self.compact = v and true or false
    local h = self.compact and ROW_H_COMPACT or ROW_H
    for _, m in ipairs(self.allModules) do
        tw(m.row, EASE, { Size = UDim2.new(1, 0, 0, h) })
        if m._arrange then m._arrange() end
    end
    if self.layoutImg then
        setIcon(self.layoutImg, self.compact and "rows-3" or "panels-top-left")
        self.layoutImg:SetAttribute("Active", self.compact)
        tw(self.layoutImg, FAST, { ImageColor3 = self.compact and T.star or T.dim })
    end

    self.edgeStrip.Visible = self.compact
    self:_setSidebar(not self.compact, true)

    if not self._hoverWired then
        self._hoverWired = true

        sig(UserInputService.InputChanged):Connect(function(i)
            if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
            if not self.compact or not self.root.Parent then return end
            local p  = UserInputService:GetMouseLocation()
            local ins = GuiService:GetGuiInset()
            local o  = self.root.AbsolutePosition
            local x, y = p.X - o.X, p.Y - ins.Y - o.Y

            local w = self._sideShown and self.SIDE_W or 16
            local inside = x >= 0 and x <= w and y >= self.TOPBAR_H and y <= self.root.AbsoluteSize.Y
            if inside and not self._sideShown then
                self:_setSidebar(true, true)
            elseif not inside and self._sideShown then
                self:_setSidebar(false, true)
            end
        end)
    end
end

function MonoUI:SetTextScale(mult)
    TEXT_SCALE = mult
    for _, d in ipairs(self.gui:GetDescendants()) do
        local base = d:GetAttribute("BaseTextSize")
        if base then
            d.TextSize = math.floor(base * mult + 0.5)
            local cap = d:FindFirstChildOfClass("UITextSizeConstraint")
            if cap then cap.MaxTextSize = d.TextSize end
        end
    end
    self._layoutHeader()
end

function MonoUI:SetFontFamily(name)
    local fam = FAMILIES[name]
    if not fam then return end
    FONT_REG, FONT, FONT_BOLD = fam[1], fam[2], fam[3]
    local byRole = { reg = FONT_REG, med = FONT, bold = FONT_BOLD }
    for _, d in ipairs(self.gui:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextBox") or d:IsA("TextButton") then
            local role = d:GetAttribute("FontRole")
            if role and byRole[role] then d.Font = byRole[role] end
        end
    end
end

function MonoUI:SetAccent(color)
    T.star, T.onTrack = color, color
    for _, tab in ipairs(self.tabs) do tab.gradient.Color = ColorSequence.new(color,T.blue) end
    if self.activeTab then self.activeTab.button.TextColor3 = color end
    for _, m in ipairs(self.allModules) do
        if m._paint then m._paint(true) end
        if m._paintStar then m._paintStar() end
    end
    for _, c in ipairs(self.categories) do
        if c == self.activeCategory then
            tw(c.iconImg, FAST, { ImageColor3 = T.onTrack })
            tw(c.label, FAST, { TextColor3 = color })
        end
    end
    if self.layoutImg and self.compact then tw(self.layoutImg, FAST, { ImageColor3 = T.star }) end

    for _, d in ipairs(self.gui:GetDescendants()) do
        local role = d:GetAttribute("AccentRole")
        if role == "fill" then
            tw(d, FAST, { BackgroundColor3 = color })
        elseif role == "track" and d:GetAttribute("AccentOn") then
            tw(d, FAST, { BackgroundColor3 = color })
        elseif role == "knob" and d:GetAttribute("AccentOn") then
            tw(d, FAST, { BackgroundColor3 = contrastKnob(color) })
        end
    end
end

function MonoUI:SetOpacity(pct)
    local a = 1 - math.clamp(pct, 20, 100) / 100
    self.root.BackgroundTransparency = a

    self.root:SetAttribute("_base_BackgroundTransparency", a)
end

function MonoUI:ResetSettings()
    for _, cfg in ipairs(self.uiSettings or {}) do
        if cfg.Title and cfg.Default ~= nil then
            local cur = cfg.Value
            if cur == nil then cur = cfg.Default end
            if cur ~= cfg.Default then
                cfg.Value = cfg.Default
                if cfg.Callback then pcall(cfg.Callback, cfg.Default) end
            end
        end
    end
    if self._refreshSettings then self._refreshSettings() end
end

function MonoUI:_buildUISettings()
    local accents = {
        Mint   = T.mint,
        Gray   = Color3.fromRGB(205, 205, 205),
        Orange = Color3.fromRGB(255, 157, 46), White = Color3.fromRGB(232, 232, 232),
        Blue   = Color3.fromRGB(80, 160, 255), Green = Color3.fromRGB(96, 210, 130),
        Red    = Color3.fromRGB(255, 92, 92),  Purple = Color3.fromRGB(178, 130, 255),
    }
    self.uiSettings = {
        { Type = "Section", Text = "ОФОРМЛЕНИЕ" },
        { Type = "Dropdown", Title = "Accent",
          Values = { "Mint", "Gray", "Orange", "White", "Blue", "Green", "Red", "Purple" },
          Default = "Mint", Callback = function(v) self:SetAccent(accents[v] or accents.Mint) end },
        { Type = "Dropdown", Title = "Font", Values = FAMILY_ORDER, Default = FAMILY_ORDER[1],
          Callback = function(v) self:SetFontFamily(v) end },
        { Type = "Dropdown", Title = "Text Size", Values = { "Small", "Normal", "Large", "Huge" },
          Default = "Normal", Callback = function(v)
              self:SetTextScale(({ Small = 1.0, Normal = 1.15, Large = 1.3, Huge = 1.45 })[v] or 1.15)
          end },
        { Type = "Slider", Title = "Opacity", Min = 40, Max = 100, Default = 100,
          Callback = function(v) self:SetOpacity(v) end },

        { Type = "Section", Text = "РАСПОЛОЖЕНИЕ" },
        { Type = "Dropdown", Title = "Categories", Values = { "Left", "Right", "Bottom" },
          Default = self.layout.side, Callback = function(v) self:SetLayout({ side = v }, true) end },
        { Type = "Dropdown", Title = "Search Bar", Values = { "Top", "Bottom" },
          Default = "Top", Callback = function(v) self:SetLayout({ search = v }, true) end },
        { Type = "Toggle", Title = "Compact Rows", Default = false,
          Callback = function(v) self:SetCompact(v) end },
        { Type = "Slider", Title = "Width", Min = 700, Max = 1100, Default = self.root.AbsoluteSize.X,
          Callback = function(v)
              if self.fullscreen then self:ToggleFullscreen() end
              self.root.Size = UDim2.fromOffset(v, self.root.AbsoluteSize.Y)
              self._preSize = self.root.Size
              self:Recenter(); self:SetLayout(nil, false)
          end },
        { Type = "Slider", Title = "Height", Min = 400, Max = 760, Default = self.root.AbsoluteSize.Y,
          Callback = function(v)
              if self.fullscreen then self:ToggleFullscreen() end
              self.root.Size = UDim2.fromOffset(self.root.AbsoluteSize.X, v)
              self._preSize = self.root.Size
              self:Recenter(); self:SetLayout(nil, false)
          end },
        { Type = "Button", Title = "Recenter Window", Callback = function() self:Recenter() end },

        { Type = "Section", Text = "УПРАВЛЕНИЕ" },
        { Type = "Toggle", Title = "Show Descriptions", Default = true,
          Callback = function(v)
              self.showDesc = v
              for _, m in ipairs(self.allModules) do if m._arrange then m._arrange() end end
          end },
        { Type = "Toggle", Title = "Show Keybinds", Default = true,
          Callback = function(v)
              for _, m in ipairs(self.allModules) do if m.chip then m.chip.Visible = v end end
          end },
        { Type = "Toggle", Title = "Animations", Default = true,
          Callback = function(v) ANIM.on = v end },
        { Type = "Toggle", Title = "Smooth Scrolling", Default = true,
          Callback = function(v) self:SetSmoothScroll(v) end },
        { Type = "Toggle", Title = "Smooth Dragging", Default = false,
          Callback = function(v) self:SetSmoothDrag(v) end },
    }
end

local activeSlider = nil
sig(UserInputService.InputChanged):Connect(function(i)
    if not activeSlider then return end
    if i.UserInputType == Enum.UserInputType.MouseMovement
        or i.UserInputType == Enum.UserInputType.Touch then
        activeSlider(i.Position.X)
    end
end)
sig(UserInputService.InputEnded):Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
        activeSlider = nil
    end
end)

local function settingValue(cfg)
    if cfg.Value == nil then cfg.Value = cfg.Default end
    return cfg.Value
end

function MonoUI:_setting(cfg, body)
    local kind = cfg.Type or "Toggle"
    body = body or self.drawerBody

    if kind == "Toggle" then

        local row = panel({ Class = "TextButton", Size = UDim2.new(1, 0, 0, 40),
            BackgroundColor3 = T.inset, BackgroundTransparency = 1,
            AutoButtonColor = false, ZIndex = 22, Parent = body }, 7)
        local lbl = text({ Text = uiName(cfg.Title) or "Переключатель", Fit = true, TextSize = 14, TextColor3 = T.text,
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0),
            Size = UDim2.new(1, -76, 0, 29), ZIndex = 23, Parent = row })
        local state = settingValue(cfg) and true or false
        local track = panel({ AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(TRACK_W, TRACK_H),
            BackgroundColor3 = state and T.onTrack or T.offTrack,
            ZIndex = 23, Parent = row }, 11)
        stroke(track, T.stroke, 11, 0.45)
        local knob = panel({ AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, state and KNOB_ON or KNOB_PAD, 0.5, 0), Size = UDim2.fromOffset(KNOB_D, KNOB_D),
            BackgroundColor3 = state and contrastKnob(T.onTrack) or T.offKnob,
            ZIndex = 24, Parent = track }, 8)
        track:SetAttribute("AccentRole", "track")
        track:SetAttribute("AccentOn", state)
        knob:SetAttribute("AccentRole", "knob")
        knob:SetAttribute("AccentOn", state)
        row.MouseEnter:Connect(function() tw(row, FAST, { BackgroundTransparency = 0 }) end)
        row.MouseLeave:Connect(function() tw(row, FAST, { BackgroundTransparency = 1 }) end)
        row.MouseButton1Click:Connect(function()
            state = not state
            cfg.Value = state
            track:SetAttribute("AccentOn", state)
            knob:SetAttribute("AccentOn", state)
            tw(track, EASE, { BackgroundColor3 = state and T.onTrack or T.offTrack })
            tw(knob, EASE, { BackgroundColor3 = state and contrastKnob(T.onTrack) or T.offKnob,
                             Position = UDim2.new(0, state and KNOB_ON or KNOB_PAD, 0.5, 0) })
            if cfg.Callback then task.spawn(cfg.Callback, state) end
        end)

    elseif kind == "Slider" then
        local row = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, ZIndex = 22, Parent = body })
        text({ Text = uiName(cfg.Title) or "Значение", Fit = true, TextSize = 14, TextColor3 = T.text,
            Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -100, 0, 22), ZIndex = 23, Parent = row })
        local min, max = cfg.Min or 0, cfg.Max or 100
        local value = settingValue(cfg) or min
        local function fmtVal(v)
            if cfg.Format then
                local ok, str = pcall(cfg.Format, v)
                if ok and type(str) == "string" then return str end
            end
            return tostring(v)
        end
        local valLbl = text({ Text = fmtVal(value), Fit = true, TextSize = 12, TextColor3 = T.onTrack,
            AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0),
            Size = UDim2.fromOffset(82, 22), TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 23, Parent = row })

        local KNOB = 14
        local bar = panel({ Position = UDim2.new(0, 10, 0, 31), Size = UDim2.new(1, -20, 0, 4),
            BackgroundColor3 = T.offTrack, ZIndex = 23, Parent = row }, 2)
        local a = math.clamp((value - min) / math.max(max - min, 1), 0, 1)
        local fill = panel({ Size = UDim2.new(a, 0, 1, 0), BackgroundColor3 = T.onTrack, ZIndex = 24, Parent = bar }, 2)
        fill:SetAttribute("AccentRole", "fill")
        local knob = panel({ AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(a, 0, 0.5, 0),
            Size = UDim2.fromOffset(KNOB, KNOB), BackgroundColor3 = T.offKnob, ZIndex = 25, Parent = bar }, KNOB / 2)
        local hit = new("TextButton", { BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
            Position = UDim2.new(0, 0, 0, 22), Size = UDim2.new(1, 0, 0, 20), ZIndex = 26, Parent = row })
        local function apply(px)
            local rel = math.clamp((px - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
            local v = math.floor(min + (max - min) * rel + 0.5)
            if cfg.Adjust then
                local ok, adj = pcall(cfg.Adjust, v)
                if ok and type(adj) == "number" then v = math.clamp(adj, min, max) end
            end
            rel = (v - min) / math.max(max - min, 1)
            fill.Size = UDim2.new(rel, 0, 1, 0)
            knob.Position = UDim2.new(rel, 0, 0.5, 0)
            if v ~= value then
                value = v; cfg.Value = v; valLbl.Text = fmtVal(v)
                if cfg.Callback then task.spawn(cfg.Callback, v) end
            end
        end
        hit.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                activeSlider = apply
                apply(i.Position.X)
            end
        end)
        hit.Destroying:Connect(function()
            if activeSlider == apply then activeSlider = nil end
        end)

    elseif kind == "Keybind" then
        local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1,
            ZIndex = 22, Parent = body })
        text({ Text = uiName(cfg.Title) or "Клавиша", Fit = true, TextSize = 14, TextColor3 = T.text,
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0),
            Size = UDim2.new(1, -116, 0, 24), ZIndex = 23, Parent = row })
        local chip = panel({ Class = "TextButton", AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(88, 28),
            BackgroundColor3 = T.inset, AutoButtonColor = false, ZIndex = 23, Parent = row }, 6)
        local lbl = text({ Text = "", Fit = true, TextSize = 12, TextColor3 = T.sub,
            Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 24, Parent = chip })
        local function repaint()
            local listening = (self.listeningCfg == cfg)
            lbl.Text = listening and "…" or (keyLabel(settingValue(cfg)) or "Нет")
            tw(lbl, FAST, { TextColor3 = listening and T.star or T.sub })
        end
        cfg._repaint = repaint
        repaint()
        chip.MouseButton1Click:Connect(function()
            local prev = self.listeningCfg
            self.listeningCfg = (prev == cfg) and nil or cfg
            if prev and prev ~= cfg and prev._repaint then prev._repaint() end
            repaint()
        end)
        chip.MouseButton2Click:Connect(function()
            if self.listeningCfg == cfg then self.listeningCfg = nil repaint() return end
            cfg.Value = cfg.Default
            if cfg.Callback then task.spawn(cfg.Callback, cfg.Value) end
            repaint()
        end)
        chip.MouseEnter:Connect(function() tw(chip, FAST, { BackgroundColor3 = T.panelHover }) end)
        chip.MouseLeave:Connect(function() tw(chip, FAST, { BackgroundColor3 = T.inset }) end)

    elseif kind == "Section" then
        local row = new("Frame", {
            Size = UDim2.new(1, 0, 0, MOBILE and 34 or 28), BackgroundTransparency = 1,
            ZIndex = 22, Parent = body,
        })
        local lbl = text({
            Text = cfg.Text or "", Font = FONT_BOLD, Fit = true, TextSize = 12,
            TextColor3 = cfg.Color or T.sub,
            AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -6),
            Size = UDim2.new(1, -28, 0, 21), ZIndex = 23, Parent = row,
        })
        local rule = new("Frame", {
            AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -11),
            Size = UDim2.new(1, -38 - math.ceil(lbl.TextBounds.X), 0, 1),
            BackgroundColor3 = T.stroke, BackgroundTransparency = 0.45,
            BorderSizePixel = 0, ZIndex = 23, Parent = row,
        })
        fadeEnds(rule, false, 0.02, 0.16)

    elseif kind == "Label" then
        local row = new("Frame", {
            Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 22, Parent = body,
        })
        local lbl = text({
            Text = cfg.Text or "", TextSize = 13, Font = FONT_REG,
            TextColor3 = cfg.Color or T.sub, Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -20, 0, 18), TextWrapped = cfg.Wrap and true or false,
            AutomaticSize = cfg.Wrap and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
            TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 23, Parent = row,
        })
        if cfg.Register then cfg.Register(function(t) lbl.Text = t or "" end) end

    elseif kind == "Input" then
        local row = new("Frame", { Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1, ZIndex = 22, Parent = body })
        text({ Text = uiName(cfg.Title) or "Ввод", TextSize = 14, TextColor3 = T.text,
            Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 0, 16), ZIndex = 23, Parent = row })
        local box = panel({ Position = UDim2.fromOffset(10, 24), Size = UDim2.new(1, -20, 0, 30),
            BackgroundColor3 = T.inset, ZIndex = 23, Parent = row }, 7)
        stroke(box, T.stroke, 7, 0.55)
        local input = new("TextBox", {
            BackgroundTransparency = 1, Text = tostring(settingValue(cfg) or ""),
            PlaceholderText = cfg.Placeholder or "", TextColor3 = T.text, PlaceholderColor3 = T.dim,
            Font = FONT_REG, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false, Position = UDim2.fromOffset(12, 0),
            Size = UDim2.new(1, -24, 1, 0), ZIndex = 24, Parent = box,
        })
        input:SetAttribute("FontRole", "reg")
        input:SetAttribute("BaseTextSize", 13)
        input.FocusLost:Connect(function(enter)
            cfg.Value = input.Text
            if cfg.Callback then task.spawn(cfg.Callback, input.Text, enter) end
        end)

    elseif kind == "Button" then
        local box = panel({ Class = "TextButton", Size = UDim2.new(1, 0, 0, 40),
            BackgroundColor3 = T.inset, AutoButtonColor = false, ZIndex = 22, Parent = body }, 7)
        local lbl = text({ Text = uiName(cfg.Title) or "Кнопка", Fit = true, TextSize = 14, TextColor3 = T.sub,
            Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 23, Parent = box })
        box.MouseEnter:Connect(function()
            tw(box, FAST, { BackgroundColor3 = T.panelHover }); tw(lbl, FAST, { TextColor3 = T.text })
        end)
        box.MouseLeave:Connect(function()
            tw(box, FAST, { BackgroundColor3 = T.inset }); tw(lbl, FAST, { TextColor3 = T.sub })
        end)
        box.MouseButton1Click:Connect(function()
            if cfg.Callback then task.spawn(cfg.Callback) end
        end)

    elseif kind == "Dropdown" then

        local values = cfg.Values or (cfg.GetValues and cfg.GetValues()) or {}
        local current = settingValue(cfg)
        local ROW_H, ENTRY_H, OPEN_MAX = 40, 34, 156

        local holder = new("Frame", { Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1,
            ClipsDescendants = true, ZIndex = 22, Parent = body })
        local box = panel({ Class = "TextButton", Size = UDim2.new(1, 0, 0, ROW_H),
            BackgroundColor3 = T.inset, AutoButtonColor = false, ZIndex = 22, Parent = holder }, 7)
        local function selection(value)
            local prefix = cfg.Title and (uiName(cfg.Title) .. "  ·  ") or ""
            return prefix .. optionLabel(cfg, value)
        end
        local lbl = text({ Text = selection(current),
            Fit = true, TextSize = 14, TextColor3 = T.sub, AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.new(1, -42, 0, 32), ZIndex = 23, Parent = box })
        local chev = icon("chevron-down", { Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -11, 0.5, 0), ImageColor3 = T.dim, ZIndex = 23, Parent = box })

        local list = new("ScrollingFrame", {
            Position = UDim2.fromOffset(0, ROW_H + 4), Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
            ScrollBarImageColor3 = T.stroke, CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 22, Parent = holder,
        })
        new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = list })

        local open, entries = false, {}
        local addEntry
        local function paintEntries()
            for v, e in pairs(entries) do
                tw(e.lbl, FAST, { TextColor3 = (v == current) and T.text or T.dim })
                tw(e.box, FAST, { BackgroundTransparency = (v == current) and 0 or 1 })
            end
        end
        addEntry = function(i, v)
            local e = panel({ Class = "TextButton", Size = UDim2.new(1, 0, 0, ENTRY_H),
                BackgroundColor3 = T.panelHover, BackgroundTransparency = 1,
                AutoButtonColor = false, LayoutOrder = i, ZIndex = 23, Parent = list }, 6)
            local el = text({ Text = optionLabel(cfg, v), Fit = true, TextSize = 14, TextColor3 = T.dim,
                AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0),
                Size = UDim2.new(1, -20, 0, 16), ZIndex = 24, Parent = e })
            entries[v] = { box = e, lbl = el }
            e.MouseEnter:Connect(function()
                if v ~= current then tw(e, FAST, { BackgroundTransparency = 0.5 }) end
            end)
            e.MouseLeave:Connect(function()
                if v ~= current then tw(e, FAST, { BackgroundTransparency = 1 }) end
            end)
            e.MouseButton1Click:Connect(function()
                current = v
                cfg.Value = v
                lbl.Text = selection(v)
                paintEntries()
                if cfg.Callback then task.spawn(cfg.Callback, v) end
            end)
        end
        for i, v in ipairs(values) do addEntry(i, v) end
        paintEntries()

        local function setOpen(v)
            open = v
            local h = open and math.min(#values * (ENTRY_H + 2), OPEN_MAX) or 0
            tw(holder, EASE, { Size = UDim2.new(1, 0, 0, ROW_H + (open and (h + 4) or 0)) })
            tw(list, EASE, { Size = UDim2.new(1, 0, 0, h) })
            tw(chev, EASE, { Rotation = open and 180 or 0 })
        end
        if cfg.GetValues then
            cfg.Refresh = function()
                for _, c in ipairs(list:GetChildren()) do
                    if c:IsA("TextButton") then c:Destroy() end
                end
                entries = {}
                values = cfg.GetValues() or {}
                local stillThere = false
                for _, v in ipairs(values) do if v == current then stillThere = true break end end
                if current ~= nil and not stillThere then
                    current, cfg.Value = nil, nil
                    lbl.Text = selection(nil)
                    if cfg.Callback then task.spawn(cfg.Callback, nil) end
                end
                for i, v in ipairs(values) do addEntry(i, v) end
                paintEntries()
            end
        end
        box.MouseButton1Click:Connect(function()
            if cfg.Refresh and not open then cfg.Refresh() end
            setOpen(not open)
        end)
        box.MouseEnter:Connect(function() tw(box, FAST, { BackgroundColor3 = T.panelHover }) end)
        box.MouseLeave:Connect(function() tw(box, FAST, { BackgroundColor3 = T.inset }) end)

        local function guard(inst)
            inst.MouseEnter:Connect(function() body.ScrollingEnabled = false end)
            inst.MouseLeave:Connect(function() body.ScrollingEnabled = true end)
        end
        guard(holder); guard(box); guard(list)
        for _, c in ipairs(list:GetChildren()) do
            if c:IsA("TextButton") then guard(c) end
        end
    end
end

local HttpService = game:GetService("HttpService")
local BASE_DIR    = "Mono MM2"
local CONFIG_DIR  = BASE_DIR .. "/configs"
local Stats               = game:GetService("Stats")
local Lighting            = game:GetService("Lighting")
local LocalizationService = game:GetService("LocalizationService")

local function canFiles()
    return typeof(writefile) == "function" and typeof(readfile) == "function"
        and typeof(listfiles) == "function"
end

function MonoUI:_page()
    local f = new("Frame", {
        Position = UDim2.fromOffset(16, self.TOPBAR_H + 13),
        Size = UDim2.new(1, -32, 1, -self.TOPBAR_H - 27),
        BackgroundTransparency = 1, Visible = false, ZIndex = 3, Parent = self.root,
    })
    return f
end

local function listRow(parent, order, height)
    local row = panel({
        Class = "TextButton", Size = UDim2.new(1, 0, 0, height or 52),
        BackgroundColor3 = T.panel, AutoButtonColor = false,
        LayoutOrder = order, ZIndex = 4, Parent = parent,
    }, 8)
    return row
end

local function scroller(parent, y)
    local sc = new("ScrollingFrame", {
        Position = UDim2.fromOffset(0, y or 0), Size = UDim2.new(1, 0, 1, -(y or 0)),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
        ScrollBarImageColor3 = T.stroke, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 3, Parent = parent,
    })
    new("UIPadding", { PaddingRight = UDim.new(0, 8), Parent = sc })
    new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = sc })
    customScrollbar(sc)
    return sc
end

local function captureRow(o)
    eachFadeTarget(o, 0, function() end)
    return o
end

local INFO_H  = MOBILE and 44 or 34
local INFO_LW = MOBILE and 124 or 180
local function infoRow(parent, order, label, value, copyText)
    local row = panel({
        Size = UDim2.new(1, 0, 0, INFO_H), BackgroundColor3 = T.panel,
        LayoutOrder = order, ZIndex = 4, Parent = parent,
    }, 7)
    text({
        Text = label, Fit = true, TextSize = 13, Font = FONT_REG, TextColor3 = T.descText,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0),
        Size = UDim2.fromOffset(INFO_LW, INFO_H - 6), ZIndex = 6, Parent = row,
    })
    local canCopy = copyText ~= nil and typeof(setclipboard) == "function"
    local pad = canCopy and 42 or 14
    local v = text({
        Text = tostring(value), TextSize = 13, TextColor3 = T.text,
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -pad, 0.5, 0),
        Size = UDim2.new(1, -INFO_LW - 22 - pad, 0, INFO_H - 6), TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6, Parent = row,
    })
    if canCopy then
        local b = new("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
            Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Text = "",
            AutoButtonColor = false, ZIndex = 7, Parent = row,
        })
        local im = icon("copy", {
            Size = UDim2.fromOffset(15, 15), AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.faint, ZIndex = 8, Parent = b,
        })
        b.MouseEnter:Connect(function() tw(im, FAST, { ImageColor3 = T.text }) end)
        b.MouseLeave:Connect(function()
            if not im:GetAttribute("Copied") then tw(im, FAST, { ImageColor3 = T.faint }) end
        end)
        b.MouseButton1Click:Connect(function()
            pcall(setclipboard, tostring(copyText))
            im:SetAttribute("Copied", true)
            setIcon(im, "check")
            im.ImageColor3 = T.onTrack
            task.delay(1.2, function()
                if im.Parent then
                    im:SetAttribute("Copied", nil)
                    setIcon(im, "copy")
                    im.ImageColor3 = T.faint
                end
            end)
        end)
    end
    captureRow(row)
    return row, v
end

local function sectionLabel(parent, order, txt)
    local f = new("Frame", {
        Size = UDim2.new(1, 0, 0, MOBILE and 34 or 28), BackgroundTransparency = 1,
        LayoutOrder = order, ZIndex = 4, Parent = parent,
    })
    local lbl = text({
        Text = txt, Font = FONT_BOLD, TextSize = 12, TextColor3 = T.sub,
        AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -6),
        Size = UDim2.new(1, -28, 0, 16), ZIndex = 5, Parent = f,
    })
    local rule = new("Frame", {
        AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -11),
        Size = UDim2.new(1, -38 - math.ceil(lbl.TextBounds.X), 0, 1),
        BackgroundColor3 = T.stroke, BackgroundTransparency = 0.45,
        BorderSizePixel = 0, ZIndex = 5, Parent = f,
    })
    fadeEnds(rule, false, 0.02, 0.16)
    return f
end

function MonoUI:_buildServer()
    local page = self:_page()
    self.pageServer = page

    text({
        Text = "Сервер", Font = FONT_BOLD, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(2, 4), Size = UDim2.fromOffset(200, 20),
        ZIndex = 4, Parent = page,
    })
    local list = scroller(page, 34)

    local live = {}

    local info = game:GetService("MarketplaceService")
    local placeName, creator, desc = "?", "?", ""
    pcall(function()
        local d = info:GetProductInfo(game.PlaceId)
        placeName = d.Name or "?"
        creator = (d.Creator and d.Creator.Name) or "?"
        desc = d.Description or ""
    end)

    local function serverKind()
        if game.PrivateServerId ~= "" then
            return game.PrivateServerOwnerId ~= 0 and "Частный (VIP)" or "Зарезервированный"
        end
        return "Открытый"
    end

    local o = 0
    local function add(label, value) o = o + 1; local _, v = infoRow(list, o, label, value); return v end
    local function addCopy(label, value)
        o = o + 1
        local _, v = infoRow(list, o, label, value, value)
        return v
    end
    local function sect(t) o = o + 1; sectionLabel(list, o, t) end

    sect("Игра")
    addCopy("Название", placeName)
    addCopy("Создатель", creator)
    addCopy("ID места", game.PlaceId)
    addCopy("Версия места", game.PlaceVersion)
    addCopy("ID создателя", game.CreatorId)
    add("Тип создателя", game.CreatorType.Name == "Group" and "Группа" or "Пользователь")
    addCopy("ID игры", game.GameId)

    sect("Сеанс")
    local jobId = game.JobId ~= "" and game.JobId or nil
    o = o + 1
    infoRow(list, o, "ID сервера", jobId or "(в Studio)", jobId)
    add("Тип сервера", serverKind())
    live.players = add("Игроков", "-")
    add("Лимит игроков", Players.MaxPlayers)
    add("Желаемое число игроков", Players.PreferredPlayers)
    live.uptime = add("Время работы", "-")
    add("Язык Roblox", (function()
        local ok, l = pcall(function() return LocalizationService.RobloxLocaleId end)
        return ok and l or "?"
    end)())

    sect("Производительность")
    live.fps = add("Кадров в секунду", "-")
    live.ping = add("Задержка", "-")
    live.mem = add("Память", "-")
    live.instances = add("Объектов", "-")

    sect("Мир")
    live.gravity = add("Гравитация", "-")
    live.time = add("Время в игре", "-")
    local quality = settings().Rendering.QualityLevel.Name
    add("Качество графики", quality == "Automatic" and "Авто" or quality:gsub("^Level0*", "Уровень "))
    add("Подгрузка мира", workspace.StreamingEnabled and "Включена" or "Выключена")
    add("Фильтрация", workspace.FilteringEnabled and "Включена" or "Выключена")

    local instText, instAt = "-", 0
    local frames, fps, acc = 0, 0, 0
    local tick = function(dt)
        frames = frames + 1
        acc = acc + dt
        if acc >= 1 then fps = frames / acc; frames, acc = 0, 0 end
    end
    sig(RunService.RenderStepped):Connect(tick)

    local function refresh()
        if not page.Visible then return end
        live.players.Text = ("%d / %d"):format(#Players:GetPlayers(), Players.MaxPlayers)
        local up = math.floor(workspace.DistributedGameTime)
        live.uptime.Text = ("%d ч %d мин %d с"):format(up // 3600, (up % 3600) // 60, up % 60)
        live.fps.Text = ("%.0f"):format(fps)
        local ok, ping = pcall(function()
            return Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
        end)
        live.ping.Text = ok and tostring(ping):gsub("ms", "мс") or "?"
        local ok2, mem = pcall(function() return Stats:GetTotalMemoryUsageMb() end)
        live.mem.Text = ok2 and ("%.0f МБ"):format(mem) or "?"
        local now2 = os.clock()
        if instAt == 0 or now2 - instAt >= 10 then
            instAt = now2
            instText = ("%d"):format(#game:GetDescendants())
        end
        live.instances.Text = instText
        live.gravity.Text = ("%.0f"):format(workspace.Gravity)
        live.time.Text = ("%.1f"):format(Lighting.ClockTime)
    end
    self._refreshServer = refresh
    task.spawn(function()
        while page.Parent do
            refresh()
            task.wait(1)
        end
    end)
end

function MonoUI:_buildPlayers()
    local page = self:_page()
    self.pagePlayers = page
    self.friends, self.targets = {}, {}

    local pageTitle = text({
        Text = "Игроки", Font = FONT_BOLD, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(2, 4), Size = UDim2.fromOffset(200, 20),
        ZIndex = 4, Parent = page,
    })
    local count = text({
        Text = "", Fit = true, TextSize = 12, TextColor3 = T.faint, AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -8, 0, 6), Size = UDim2.new(1, -113, 0, 22),
        TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 4, Parent = page,
    })
    local listWrap = new("Frame", {
        Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 1, -34),
        BackgroundTransparency = 1, ZIndex = 3, Parent = page,
    })
    local list = scroller(listWrap, 0)

    local detail = new("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Visible = false, ZIndex = 3, Parent = page,
    })
    local backBtn = new("TextButton", {
        Position = UDim2.fromOffset(0, 2), Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        ZIndex = 6, Parent = detail,
    })
    local backImg = icon("arrow-left", {
        Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = T.sub, ZIndex = 7, Parent = backBtn,
    })
    backBtn.MouseEnter:Connect(function() tw(backImg, FAST, { ImageColor3 = T.text }) end)
    backBtn.MouseLeave:Connect(function() tw(backImg, FAST, { ImageColor3 = T.sub }) end)

    local card = panel({
        Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, -8, 0, 108),
        BackgroundColor3 = T.panel, ZIndex = 4, Parent = detail,
    }, 8)
    local pfp = panel({
        Class = "ImageLabel", AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.fromOffset(76, 76),
        BackgroundColor3 = T.inset, ZIndex = 6, Parent = card,
    }, 38)
    pfp.ScaleType = Enum.ScaleType.Fit
    local dName = text({
        Text = "", Font = FONT_BOLD, Fit = true, TextSize = 17, TextColor3 = T.text,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 108, 0.5, -16),
        Size = UDim2.new(1, -130, 0, 20), TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 6, Parent = card,
    })
    local uName = text({
        Text = "", Fit = true, TextSize = 13, Font = FONT_REG, TextColor3 = T.descText,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 108, 0.5, 6),
        Size = UDim2.new(1, -130, 0, 16), ZIndex = 6, Parent = card,
    })
    local tagLbl = text({
        Text = "", Fit = true, TextSize = 12, Font = FONT_REG, TextColor3 = T.star,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 108, 0.5, 28),
        Size = UDim2.new(1, -130, 0, 14), ZIndex = 6, Parent = card,
    })
    local dList = scroller(detail, 152)
    dList.Size = UDim2.new(1, 0, 1, -152)

    local detailToken = 0
    local function openDetail(plr)
        detailToken = detailToken + 1
        local myToken = detailToken
        for _, c in ipairs(dList:GetChildren()) do
            if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
        end
        dName.Text = plr.DisplayName
        uName.Text = "@" .. plr.Name
        local tags = {}
        if self.friends[plr.Name] then tags[#tags + 1] = "Друг" end
        if self.targets[plr.Name] then tags[#tags + 1] = "Цель" end
        if plr == Players.LocalPlayer then tags[#tags + 1] = "You" end
        tagLbl.Text = table.concat(tags, "  -  ")

        pfp.Image = ""
        task.spawn(function()

            local ok, url = pcall(function()
                return Players:GetUserThumbnailAsync(plr.UserId,
                    Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
            end)
            if ok and url and pfp.Parent then pfp.Image = url end
        end)

        local o = 0
        local function add(label, value) o = o + 1; local _, v = infoRow(dList, o, label, value); return v end
        local function addCopy(label, value)
            o = o + 1
            local _, v = infoRow(dList, o, label, value, value)
            return v
        end
        local function sect(t) o = o + 1; sectionLabel(dList, o, t) end

        sect("Аккаунт")
        addCopy("ID игрока", plr.UserId)
        addCopy("Имя в игре", plr.DisplayName)
        addCopy("Имя пользователя", plr.Name)
        add("Возраст аккаунта", plr.AccountAge .. " дн.")
        local memberships = { None = "Нет", Premium = "Премиум", BuildersClub = "Клуб строителей",
            TurboBuildersClub = "Турбоклуб строителей", OutrageousBuildersClub = "Суперклуб строителей" }
        add("Подписка", memberships[plr.MembershipType.Name] or plr.MembershipType.Name)
        add("Язык", plr.LocaleId ~= "" and plr.LocaleId or "?")
        add("Команда", plr.Team and plr.Team.Name or "Нет")
        add("Подписан на вас", plr.FollowUserId == Players.LocalPlayer.UserId and "Да" or "Нет")

        if self.DetailExtra then
            local ok, extra = pcall(self.DetailExtra, plr)
            if ok and type(extra) == "table" then
                for _, grp in ipairs(extra) do
                    if grp.Section then sect(grp.Section) end
                    for _, pair in ipairs(grp.Rows or {}) do
                        if pair[3] then addCopy(pair[1], pair[2]) else add(pair[1], pair[2]) end
                    end
                end
            end
        end
        self:_fade(listWrap, 1, FAST)
        task.delay(0.10, function()
            if myToken ~= detailToken then return end
            listWrap.Visible = false
            pageTitle.Visible = false
            detail.Visible = true
            self:_setFade(detail, 1)
            self:_fade(detail, 0, OPEN)
        end)
    end

    backBtn.MouseButton1Click:Connect(function()
        detailToken = detailToken + 1
        self:_fade(detail, 1, FAST)
        task.delay(0.10, function()
            detail.Visible = false
            pageTitle.Visible = true
            listWrap.Visible = true
            self:_setFade(listWrap, 1)
            self:_fade(listWrap, 0, OPEN)
        end)
    end)

    local function mark(store, plr, on, img, color)
        store[plr.Name] = on or nil
        tw(img, FAST, { ImageColor3 = on and color or T.faint })
    end

    local targetIcons = {}
    local function rebuild()
        table.clear(targetIcons)
        for _, c in ipairs(list:GetChildren()) do
            if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
        end
        local players = Players:GetPlayers()
        count.Text = ("Игроков на сервере — %d"):format(#players)
        for i, plr in ipairs(players) do
            local row = listRow(list, i)
            local me = plr == Players.LocalPlayer
            text({
                Text = plr.DisplayName .. (me and "  (вы)" or ""),
                Fit = true, TextSize = 14, TextColor3 = T.text, AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 16, 0.5, -8), Size = UDim2.new(1, -108, 0, 20),
                ZIndex = 6, Parent = row,
            })
            text({
                Text = "@" .. plr.Name, Fit = true, TextSize = 12, Font = FONT_REG, TextColor3 = T.descText,
                AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 9),
                Size = UDim2.new(1, -108, 0, 16), ZIndex = 6, Parent = row,
            })

            if not me then
                local fBtn = new("TextButton", {
                    AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0),
                    Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Text = "",
                    AutoButtonColor = false, ZIndex = 7, Parent = row,
                })
                local fImg = icon("heart", {
                    Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    ImageColor3 = self.friends[plr.Name] and T.star or T.faint,
                    ZIndex = 8, Parent = fBtn,
                })
                fBtn.MouseButton1Click:Connect(function()
                    mark(self.friends, plr, not self.friends[plr.Name], fImg, T.star)
                end)

                local tBtn = new("TextButton", {
                    AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0),
                    Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Text = "",
                    AutoButtonColor = false, ZIndex = 7, Parent = row,
                })
                local tImg = icon("crosshair", {
                    Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    ImageColor3 = self.targets[plr.Name] and Color3.fromRGB(255, 92, 92) or T.faint,
                    ZIndex = 8, Parent = tBtn,
                })
                targetIcons[plr.Name] = tImg
                tBtn.MouseButton1Click:Connect(function()
                    local on = not self.targets[plr.Name]
                    if on then
                        for other, img in pairs(targetIcons) do
                            if other ~= plr.Name and self.targets[other] then
                                self.targets[other] = nil
                                tw(img, FAST, { ImageColor3 = T.faint })
                            end
                        end
                    end
                    mark(self.targets, plr, on, tImg, Color3.fromRGB(255, 92, 92))
                    if self.TargetChanged then pcall(self.TargetChanged, plr.Name, on) end
                end)
            end

            row.MouseButton1Click:Connect(function()
                if not self.modalOpen then openDetail(plr) end
            end)
            row.MouseEnter:Connect(function()
                if not self.modalOpen then tw(row, FAST, { BackgroundColor3 = T.panelHover }) end
            end)
            row.MouseLeave:Connect(function() tw(row, FAST, { BackgroundColor3 = T.panel }) end)
        end
    end

    self._rebuildPlayers = function()
        detail.Visible = false
        listWrap.Visible = true
        rebuild()
    end
    rebuild()
    sig(Players.PlayerAdded):Connect(function() task.defer(self._rebuildPlayers) end)
    sig(Players.PlayerRemoving):Connect(function() task.defer(self._rebuildPlayers) end)
end

function MonoUI:GetConfig()
    local mods = {}
    for _, m in ipairs(self.allModules) do
        mods[m.name] = { state = m.state, bind = m.bind, favorite = m.favorite or false }
    end
    local sets = {}
    for _, cfg in ipairs(self.uiSettings or {}) do

        if cfg.Title then
            local v = cfg.Value
            if v == nil then v = cfg.Default end
            sets[cfg.Title] = v
        end
    end
    return { modules = mods, settings = sets,
             friends = self.friends or {}, targets = self.targets or {} }
end

function MonoUI:LoadConfig(data)
    if type(data) ~= "table" then return false end

    for _, cfg in ipairs(self.uiSettings or {}) do
        local v = data.settings and data.settings[cfg.Title]
        if v ~= nil then
            if MOBILE and (cfg.Title == "Width" or cfg.Title == "Height") then
                v = math.clamp(tonumber(v) or cfg.Default, cfg.Min, cfg.Max)
            end
            cfg.Value = v
            if cfg.Callback then pcall(cfg.Callback, v) end
        end
    end
    for _, m in ipairs(self.allModules) do
        local d = data.modules and data.modules[m.name]
        if d then
            m:SetBind(d.bind)
            m:SetFavorite(d.favorite)
            if not m.action and m.state ~= d.state then m:Toggle(d.state) end
        end
    end
    self.friends = data.friends or {}
    self.targets = data.targets or {}
    if self._rebuildPlayers then self._rebuildPlayers() end
    return true
end

function MonoUI:_configPath(name) return CONFIG_DIR .. "/" .. name .. ".json" end

function MonoUI:ListConfigs()
    if not canFiles() then return {} end
    if typeof(isfolder) == "function" and not isfolder(CONFIG_DIR) then
        pcall(makefolder, BASE_DIR); pcall(makefolder, CONFIG_DIR)
    end
    local out = {}
    local ok, files = pcall(listfiles, CONFIG_DIR)
    if ok then
        for _, f in ipairs(files) do
            local n = tostring(f):match("([^/\\]+)%.json$")
            if n then out[#out + 1] = n end
        end
    end
    table.sort(out)
    return out
end

function MonoUI:SaveConfig(name)
    if not canFiles() or name == "" then return false, "Нет доступа к файлам" end
    if typeof(isfolder) == "function" and not isfolder(CONFIG_DIR) then
        pcall(makefolder, BASE_DIR); pcall(makefolder, CONFIG_DIR)
    end
    local ok, encoded = pcall(function() return HttpService:JSONEncode(self:GetConfig()) end)
    if not ok then return false, "Ошибка кодирования профиля" end
    local wrote = pcall(writefile, self:_configPath(name), encoded)
    return wrote, wrote and "Сохранено" or "Ошибка записи"
end

function MonoUI:DeleteConfig(name)
    if typeof(delfile) ~= "function" then return false end
    return pcall(delfile, self:_configPath(name))
end

function MonoUI:_buildConfigs()
    local page = self:_page()
    self.pageConfigs = page

    text({
        Text = "Профили", Font = FONT_BOLD, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(2, 4), Size = UDim2.fromOffset(200, 20),
        ZIndex = 4, Parent = page,
    })
    local status = text({
        Text = "", Fit = true, TextSize = 12, TextColor3 = T.faint, AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -8, 0, 6), Size = UDim2.new(1, -120, 0, 22),
        TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 4, Parent = page,
    })

    local bar = panel({
        Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, -8, 0, 42),
        BackgroundColor3 = T.inset, ZIndex = 3, Parent = page,
    }, 8)
    stroke(bar, T.stroke, 8, 0.55)
    local nameBox = new("TextBox", {
        BackgroundTransparency = 1, Text = "", PlaceholderText = "Название профиля…",
        TextColor3 = T.text, PlaceholderColor3 = T.dim, Font = FONT_REG, TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
        Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -139, 1, 0),
        ZIndex = 4, Parent = bar,
    })
    nameBox:SetAttribute("FontRole", "reg")
    nameBox:SetAttribute("BaseTextSize", 14)
    local saveBtn = panel({
        Class = "TextButton", AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(110, 32),
        BackgroundColor3 = T.mint, AutoButtonColor = false, ZIndex = 5, Parent = bar,
    }, 6)
    text({
        Text = "Сохранить", Fit = true, TextSize = 13, TextColor3 = T.dark, Font = FONT_BOLD, Size = UDim2.fromScale(1, 1),
        TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 6, Parent = saveBtn,
    })
    saveBtn.MouseEnter:Connect(function() tw(saveBtn, FAST, { BackgroundColor3 = T.blue }) end)
    saveBtn.MouseLeave:Connect(function() tw(saveBtn, FAST, { BackgroundColor3 = T.mint }) end)

    local list = scroller(page, 88)

    local function flash(msg)
        status.Text = msg
        task.delay(2.5, function() if status.Text == msg then status.Text = "" end end)
    end

    local function refresh()
        for _, c in ipairs(list:GetChildren()) do
            if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
        end
        local names = self:ListConfigs()
        if #names == 0 then
            text({
                Text = canFiles() and "Сохранённых профилей пока нет."
                    or "Файлы недоступны. Сохранить профиль не получится.",
                TextSize = 13, Font = FONT_REG, TextColor3 = T.faint,
                Size = UDim2.new(1, 0, 0, 42), TextWrapped = true, ZIndex = 5, Parent = list,
            })
            return
        end
        for i, n in ipairs(names) do
            local stacked = page.AbsoluteSize.X < 510
            local row = listRow(list, i, stacked and 80 or 52)
            text({
                Text = n, TextSize = 14, TextColor3 = T.text, AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 14, stacked and 0 or 0.5, stacked and 18 or 0),
                Size = UDim2.new(1, stacked and -28 or -358, 0, 23), TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 6, Parent = row,
            })
            local function chip(label, index, cb, danger)
                local b = panel({
                    Class = "TextButton", AnchorPoint = Vector2.new(1, 0.5),
                    Position = stacked and UDim2.new((index+1)/3, -8, 0, 55) or UDim2.new(1, -12 - (2-index)*106, 0.5, 0),
                    Size = stacked and UDim2.new(1/3, -11, 0, 34) or UDim2.fromOffset(100, 32),
                    BackgroundColor3 = T.inset, AutoButtonColor = false, ZIndex = 7, Parent = row,
                }, 6)
                local l = text({
                    Text = label, Fit = true, TextSize = 14, TextColor3 = T.sub, Size = UDim2.fromScale(1, 1),
                    TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8, Parent = b,
                })
                b.MouseEnter:Connect(function()
                    tw(b, FAST, { BackgroundColor3 = danger and Color3.fromRGB(120, 40, 40) or T.panelHover })
                    tw(l, FAST, { TextColor3 = T.text })
                end)
                b.MouseLeave:Connect(function()
                    tw(b, FAST, { BackgroundColor3 = T.inset }); tw(l, FAST, { TextColor3 = T.sub })
                end)
                b.MouseButton1Click:Connect(cb)
                return b
            end
            chip("Загрузить", 0, function()
                local ok, raw = pcall(readfile, self:_configPath(n))
                if not ok then flash("Не удалось прочитать профиль • " .. n) return end
                local okd, data = pcall(function() return HttpService:JSONDecode(raw) end)
                if not okd then flash(n .. " повреждён") return end
                self:LoadConfig(data)
                flash("Загружен профиль • " .. n)
            end)
            chip("Сохранить", 1, function()
                local ok = self:SaveConfig(n)
                flash(ok and ("Обновлён профиль • " .. n) or "Ошибка сохранения")
            end, false)
            chip("Удалить", 2, function()
                if self:DeleteConfig(n) then flash("Удалён профиль • " .. n); refresh()
                else flash("Ошибка удаления") end
            end, true)
        end
    end

    saveBtn.MouseButton1Click:Connect(function()
        local n = nameBox.Text:gsub(utf8.charpattern, function(letter)
            if letter:match("^[%w _%-]$") or letter:match("^[\208\209][\128-\191]$") then return letter end
            return ""
        end):gsub("^%s+", ""):gsub("%s+$", "")
        if n == "" then flash("Введите название профиля") return end
        local ok, why = self:SaveConfig(n)
        flash(ok and ("Сохранён профиль • " .. n) or why)
        if ok then nameBox.Text = ""; refresh() end
    end)

    self._refreshConfigs = refresh
    refresh()
end

function MonoUI:_buildSettings()
    local page = self:_page()
    self.pageSettings = page

    text({
        Text = "Настройки", Font = FONT_BOLD, TextSize = 16, TextColor3 = T.text,
        Position = UDim2.fromOffset(2, 4), Size = UDim2.fromOffset(200, 20),
        ZIndex = 4, Parent = page,
    })

    local list = scroller(page, 34)
    local lay = list:FindFirstChildWhichIsA("UIListLayout")
    if lay then lay.Padding = UDim.new(0, 10) end

    self._refreshSettings = function()
        for _, c in ipairs(list:GetChildren()) do
            if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
        end
        list.ScrollingEnabled = true
        for _, s in ipairs(self.uiSettings or {}) do self:_setting(s, list) end
    end
end

function MonoUI:_buildPages()
    self:_buildSettings()
    self:_buildPlayers()
    self:_buildServer()
    self:_buildConfigs()
end

return MonoUI

]==]

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting         = game:GetService("Lighting")
local TeleportService  = game:GetService("TeleportService")
local HttpService      = game:GetService("HttpService")
local RS               = game:GetService("ReplicatedStorage")
local TweenService     = game:GetService("TweenService")
local VirtualUser; pcall(function() VirtualUser=game:GetService("VirtualUser") end)
local GuiService       = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer
local Camera      = workspace.CurrentCamera

local rndSeed = Random.new(tick() * 1e6 % 2147483647)
local function rnd(len)
    local pool = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    local out = {}
    for i = 1, (len or rndSeed:NextInteger(9, 15)) do
        local j = rndSeed:NextInteger(1, #pool)
        out[i] = pool:sub(j, j)
    end
    return table.concat(out)
end
local Fallback={n=0,used={}}
function Fallback.note(system,level,why,mods)
    Fallback.n=Fallback.n+1
    Fallback.used[Fallback.n]={system=system,level=level,why=why,mods=mods or {}}
end
function Fallback.text()
    if Fallback.n==0 then return nil end
    local out={}
    for i=1,Fallback.n do
        local f=Fallback.used[i]
        out[#out+1]=f.system.." · "..f.level.."\n"..f.why.."."
        if #f.mods>0 then out[#out+1]="   "..table.concat(f.mods,", ") end
    end
    return table.concat(out,"\n")
end

local function protect(inst)
    pcall(function()
        if typeof(syn) == "table" and syn.protect_gui then syn.protect_gui(inst)
        elseif typeof(protectgui) == "function" then protectgui(inst) end
    end)
end

local mountTarget
do
    local mountLevel
    local function try(f) local ok,v=pcall(f); if ok and typeof(v)=="Instance" then return v end end
    mountTarget = typeof(gethui)=="function" and try(gethui) or nil
    if mountTarget then mountLevel="gethui" end
    if not mountTarget then
        mountTarget = try(function()
            local c=game:GetService("CoreGui")
            local probe=Instance.new("Folder"); probe.Parent=c; probe:Destroy()
            return c
        end)
        if mountTarget then mountLevel="CoreGui" end
    end
    if not mountTarget then
        mountTarget = try(function() return LocalPlayer:FindFirstChildOfClass("PlayerGui") end)
            or LocalPlayer:WaitForChild("PlayerGui",10)
        mountLevel="PlayerGui"
    end
    if mountLevel~="gethui" then
        Fallback.note("Отображение меню",mountLevel,
            mountLevel=="CoreGui" and "Функция gethui недоступна. Интерфейс в CoreGui может быть виден игре"
                or "Недоступны gethui и CoreGui. Интерфейс в PlayerGui виден игре",
            {"Всё меню","подсветка"})
    end
end
local GENV = (typeof(getgenv) == "function") and getgenv() or nil

pcall(function() if GENV and GENV.MONO_Unload then GENV.MONO_Unload() end end)
pcall(function()
    if GENV and type(GENV.MONO_GUIS) == "table" then
        for _, g in ipairs(GENV.MONO_GUIS) do pcall(function() g:Destroy() end) end
    end
end)
for _, g in ipairs(mountTarget:GetChildren()) do
    if g.Name == "Obsidian" or g.Name == "MONO_ESP" or g.Name == "MONO_MINI" then pcall(function() g:Destroy() end) end
end
local TRACKED = {}
if GENV then GENV.MONO_GUIS = TRACKED end
pcall(function()
    if STATE and STATE.onCleanup then
        STATE.onCleanup(function()
            pcall(function() if GENV and GENV.MONO_Unload then GENV.MONO_Unload() end end)
            pcall(function() if typeof(cleardrawcache) == "function" then cleardrawcache() end end)
        end)
    end
end)
local function trackGui(inst) table.insert(TRACKED, inst); protect(inst); return inst end

if typeof(loadstring)~="function" then
    return error("[CHILE PROJECT] Для интерфейса нужна функция loadstring, но она недоступна.",0)
end
local MonoUI=loadstring(MONOUI_SOURCE)()

local UI={}
local Window
local Unloaded=false
local function isDead() return Unloaded or (Window and Window._destroyed) end

local function create(class,props,children)
    local o=Instance.new(class)
    for k,v in pairs(props or {}) do o[k]=v end
    for _,c in ipairs(children or {}) do c.Parent=o end
    return o
end
local flags={autoKill=false,autoFlingMurderer=false,autoFlingSheriff=false,knifeWalls=false,gunWalls=false,instantKnife=false,gunEsp=false,gunEspDist=false,autoGun=false,aimbot=false,silentAim=false,showFov=false,
    fly=false,flySpeed=60,noclip=false,infJump=false,unlockCam=false,
    espBox=false,espChams=false,footsteps=false,footMine=false,espFill=false,espNames=false,espRoleTags=false,espSkeleton=false,killFeed=false,coinEsp=false,espTracers=false,espAvatar=false,espMaxDist=0,espTracerFrom="Bottom",espBox3D=false,
    fullbright=false,fpsBoost=false,autoCoins=false,murdererNotify=false,antiAfk=false,
    flingPower=10000,flingSeconds=1,trapEsp=false,antiTrap=false,antiFling=false}
local COLLECT_SPEED=16
local aimFov=120
local flinging=false
local Mono={
    tpAt=-10, TP_GRACE=2.5,
    plrs={},
    unclip=setmetatable({},{__mode="k"}),
    mobUp=false, mobDown=false, mobAim=false,
    camThru=nil,
    COIN_MAX_DIST=250,
    wantPS=false,
    wantNoclip=false,
    tagOwners={},
    guiN=0, guiT=0, guiIns=0,
}
function Mono.teleporting() return os.clock()-Mono.tpAt<Mono.TP_GRACE end
function Mono.markTeleport() Mono.tpAt=os.clock() end
Mono.selfTpAt=-10
function Mono.markSelfTP() Mono.selfTpAt=os.clock() end
function Mono.selfTeleporting() return os.clock()-Mono.selfTpAt<0.35 end
local instantFiredAt=-10
local unstick
local conns={}
local function bind(sig,fn) local c=sig:Connect(fn);table.insert(conns,c);return c end
local function notify(msg,t)
    if not Window then return end
    return Window:Notify({Title="CHILE PROJECT",Content=tostring(msg),Duration=t or 3})
end
function Mono.aimCenter()
    local m=UserInputService:GetMouseLocation()
    local x,y=m.X,m.Y
    local ml=LocalPlayer:FindFirstChild("PlayerScripts")
    ml=ml and ml:FindFirstChild("MouseLock")
    if ml and ml:GetAttribute("Enabled")==true
        and UserInputService.PreferredInput~=Enum.PreferredInput.Gamepad then
        local vs=Camera.ViewportSize
        x,y=vs.X*0.5,vs.Y*0.5
    end
    return Vector2.new(x,y)
end
function Mono.aimViewport() return Mono.aimCenter() end
function Mono.mouseGui()
    local c=Mono.aimCenter()
    local ins=GuiService:GetGuiInset()
    return Vector2.new(c.X-ins.X, c.Y-ins.Y)
end

local MM2_UNIVERSE=66654135
local hopFallbackPlace
local function fetchServers(placeId,maxPages,order)
    local out,cursor={},nil
    for _=1,(maxPages or 4) do
        local url="https://games.roblox.com/v1/games/"..placeId.."/servers/Public?sortOrder="..(order or "Asc").."&limit=100"
        if cursor then url=url.."&cursor="..HttpService:UrlEncode(cursor) end
        local ok,res=pcall(function() return game:HttpGet(url) end)
        if not ok then break end
        local ok2,d=pcall(function() return HttpService:JSONDecode(res) end)
        if not (ok2 and d and d.data) then break end
        for _,sv in ipairs(d.data) do out[#out+1]=sv end
        cursor=d.nextPageCursor
        if not cursor then break end
    end
    return out
end
bind(TeleportService.TeleportInitFailed,function(plr)
    if plr==LocalPlayer then Mono.hopFailed=true end
end)
local function hopServers(placeId,excludeJob,fallbackTeleport)
    task.spawn(function()
        local function gather(all,minFree)
            local t={}
            for _,sv in ipairs(all) do
                if sv.id and sv.id~=excludeJob
                    and ((sv.maxPlayers or 0)-(sv.playing or 0))>=minFree then t[#t+1]=sv end
            end
            return t
        end
        local all=fetchServers(placeId,2,"Desc")
        local cand=gather(all,2)
        if #cand==0 then
            all=fetchServers(placeId,3,"Asc")
            cand=gather(all,2)
        end
        if #cand==0 then cand=gather(all,1) end
        if #cand==0 then
            if fallbackTeleport then
                notify("Roblox подбирает сервер…")
                pcall(function() TeleportService:Teleport(placeId,LocalPlayer) end)
            else
                notify("Свободных серверов нет. Попробуйте чуть позже.",5)
            end
            return
        end
        table.sort(cand,function(a,b) return (a.playing or 0)>(b.playing or 0) end)
        local top=math.min(#cand,15)
        for i=top,2,-1 do local j=math.random(1,i); cand[i],cand[j]=cand[j],cand[i] end
        hopFallbackPlace=placeId
        for i=1,math.min(#cand,4) do
            Mono.hopFailed=false
            local sv=cand[i]
            pcall(function() TeleportService:TeleportToPlaceInstance(placeId,sv.id,LocalPlayer) end)
            local t0=os.clock()
            while os.clock()-t0<7 and not Mono.hopFailed do task.wait(0.2) end
            if not Mono.hopFailed then return end
            notify("Места закончились. Ищем другой сервер…",2)
        end
        hopFallbackPlace=nil
        notify("Все найденные серверы заполнены. Попробуйте позже.",5)
    end)
end
local function rejoin() notify("Повторное подключение…"); pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,game.JobId,LocalPlayer) end) end
local function serverHop() notify("Поиск сервера…"); hopServers(game.PlaceId,game.JobId,true) end
if game.GameId~=MM2_UNIVERSE then
    local gui=trackGui(create("ScreenGui",{Name=rnd(),ResetOnSpawn=false,IgnoreGuiInset=true,
        DisplayOrder=1000,Parent=mountTarget}))
    local shade=create("Frame",{Name=rnd(),Size=UDim2.fromScale(1,1),
        BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=1,
        BorderSizePixel=0,ZIndex=1,Parent=gui})
    local PAD,CARD_W=22,math.min(368, math.max(282, gui.AbsoluteSize.X-24))
    local BODY_W=CARD_W-PAD*2
    local BODY_TEXT="CHILE PROJECT работает только в Murder Mystery 2.\nЗайдите в MM2 и запустите скрипт ещё раз."
    local LINE_H=1.15
    local bodyH=36
    do
        local okS,sz=pcall(function()
            return game:GetService("TextService"):GetTextSize(
                BODY_TEXT,16,Enum.Font.SourceSans,Vector2.new(BODY_W,1000))
        end)
        if okS and sz then bodyH=math.ceil(sz.Y*LINE_H)+2 end
    end
    local TITLE_Y,TITLE_H,GAP,BTN_H=PAD,22,14,34
    local BODY_Y=TITLE_Y+TITLE_H+GAP
    local CARD_H=BODY_Y+bodyH+22+BTN_H+PAD
    local card=create("Frame",{Name=rnd(),AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(math.floor(CARD_W*0.94),math.floor(CARD_H*0.94)),
        BackgroundColor3=Color3.fromRGB(20,32,51),BackgroundTransparency=1,
        BorderSizePixel=0,ZIndex=2,Parent=gui},
        {create("UICorner",{CornerRadius=UDim.new(0,12)})})
    local edge=create("UIStroke",{Color=Color3.fromRGB(67,114,138),Thickness=1,Transparency=1,
        ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=card})
    local title=create("TextLabel",{Name=rnd(),BackgroundTransparency=1,
        Position=UDim2.fromOffset(PAD,TITLE_Y),Size=UDim2.fromOffset(BODY_W,TITLE_H),
        Font=Enum.Font.SourceSansBold,TextSize=18,TextColor3=Color3.fromRGB(255,255,255),
        TextTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,
        Text="Игра не поддерживается",ZIndex=3,Parent=card})
    local body=create("TextLabel",{Name=rnd(),BackgroundTransparency=1,
        Position=UDim2.fromOffset(PAD,BODY_Y),Size=UDim2.fromOffset(BODY_W,bodyH),
        Font=Enum.Font.SourceSans,TextSize=16,TextColor3=Color3.fromRGB(189,208,230),
        LineHeight=LINE_H,
        TextTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,
        Text=BODY_TEXT,ZIndex=3,Parent=card})
    local okBtn=create("TextButton",{Name=rnd(),AnchorPoint=Vector2.new(1,1),
        Position=UDim2.new(1,-PAD,1,-PAD),Size=UDim2.fromOffset(96,BTN_H),
        BackgroundColor3=Color3.fromRGB(93,236,207),BackgroundTransparency=1,
        AutoButtonColor=false,Text="",ZIndex=3,Parent=card},
        {create("UICorner",{CornerRadius=UDim.new(0,8)})})
    local okLbl=create("TextLabel",{Name=rnd(),BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
        Font=Enum.Font.SourceSansBold,TextSize=16,TextColor3=Color3.fromRGB(8,30,41),
        TextTransparency=1,Text="Понятно",ZIndex=4,Parent=okBtn})

    local IN=TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
    local function fade(to)
        TweenService:Create(shade,to and IN or TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.In),
            {BackgroundTransparency=to and 0.5 or 1}):Play()
        local ti=to and IN or TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
        TweenService:Create(card,ti,{BackgroundTransparency=to and 0 or 1}):Play()
        TweenService:Create(edge,ti,{Transparency=to and 0.25 or 1}):Play()
        TweenService:Create(title,ti,{TextTransparency=to and 0 or 1}):Play()
        TweenService:Create(body,ti,{TextTransparency=to and 0 or 1}):Play()
        TweenService:Create(okBtn,ti,{BackgroundTransparency=to and 0 or 1}):Play()
        TweenService:Create(okLbl,ti,{TextTransparency=to and 0 or 1}):Play()
    end
    fade(true)
    TweenService:Create(card,TweenInfo.new(0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
        {Size=UDim2.fromOffset(CARD_W,CARD_H)}):Play()

    okBtn.MouseEnter:Connect(function()
        TweenService:Create(okBtn,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(235,235,235)}):Play()
    end)
    okBtn.MouseLeave:Connect(function()
        TweenService:Create(okBtn,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(205,205,205)}):Play()
    end)

    local closing=false
    local function dismiss()
        if closing then return end
        closing=true
        Unloaded=true
        fade(false)
        task.delay(0.2,function()
            pcall(function() gui:Destroy() end)
            pcall(function() if GENV then GENV.MONO_Unload=nil end end)
        end)
    end
    okBtn.MouseButton1Click:Connect(dismiss)

    pcall(function() if GENV then GENV.MONO_Unload=function()
        Unloaded=true
        pcall(function() gui:Destroy() end)
        GENV.MONO_Unload=nil
    end end end)
    return
end

-- CHILE PROJECT • Прозрачная проверка доступа к этой копии
local ChileAccess = (function()
    local endpoint = "https://chile-telegram-api-ck7r.squareskunk32.chatgpt.site"
    local channel = "bff176ba89ca2927fe75fea20232935e8bd710e8e1f05946"
    local scope = "mm2"
    local name = "Murder Mystery 2"
    local api = { active = false, pending = false, closed = false }
    local players = game:GetService("Players")
    local player = players.LocalPlayer
    local exitLinks = {}
    local beatInterval = 6
    local httpService = game:GetService("HttpService")
    local display, owner, heartbeat, session, profile
    local host, choice, consentWindow, sending
    local rgb, px = Color3.fromRGB, UDim2.fromOffset
    local accent = rgb(114, 236, 218)
    local white = rgb(241, 246, 255)
    local muted = rgb(186, 202, 224)

    -- Отдельное окно для входа и причин отказа. Оно не запускает функции игры.
    local function element(class, parent, properties)
        local obj = Instance.new(class)
        for key, value in pairs(properties) do obj[key] = value end
        obj.Parent = parent
        return obj
    end
    local function rounded(obj, n)
        element("UICorner", obj, {CornerRadius = UDim.new(0,n)})
    end
    local function hide()
        if display then
            local old = display
            display = nil
            old:Destroy()
        end
    end
    local function card(heading, message, mode, remember)
        hide()
        if not host or not host.Parent then return end
        local height=mode=="consent" and 412 or 346
        local root = element("ScreenGui", host, {
            Name="CHILE_Access_"..scope, DisplayOrder=12000, ResetOnSpawn=false,
            ZIndexBehavior=Enum.ZIndexBehavior.Sibling, IgnoreGuiInset=false
        })
        display = root
        local shade = element("Frame", root, {
            Size=UDim2.fromScale(1,1), BackgroundColor3=rgb(4,9,18),
            BackgroundTransparency=0.34, BorderSizePixel=0, Active=true
        })
        local box = element("Frame", shade, {
            Size=px(478,height), AnchorPoint=Vector2.new(0.5,0.5),
            Position=UDim2.fromScale(0.5,0.5), BorderSizePixel=0,
            BackgroundColor3=rgb(16,25,43)
        })
        rounded(box,20)
        element("UIStroke",box,{Color=rgb(73,101,130),Thickness=1,Transparency=0.2})
        local scale = element("UIScale",box,{Scale=1})
        local function fit()
            local v=shade.AbsoluteSize
            if v.X>0 and v.Y>0 then
                scale.Scale=math.clamp(math.min((v.X-20)/478,(v.Y-20)/height),0.25,1.12)
            end
        end
        shade:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
        fit()
        local function label(text,x,y,w,h,size,color,bold)
            return element("TextLabel",box,{
                Text=text,BackgroundTransparency=1,TextColor3=color,
                Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,
                TextSize=size,Position=px(x,y),Size=px(w,h),
                TextXAlignment=Enum.TextXAlignment.Left,RichText=false
            })
        end
        for i=0,1 do
            local bar = element("Frame",box,{
                Position=px(29+i*10,25-i*3),Size=px(7,23),Rotation=22,
                BackgroundColor3=i==0 and accent or rgb(156,170,255),BorderSizePixel=0
            })
            rounded(bar,5)
        end
        label("CHILE PROJECT",58,20,166,28,15,white,true)
        local appLabel=label(name,220,20,230,28,14,accent,true)
        appLabel.TextXAlignment=Enum.TextXAlignment.Right
        element("Frame",box,{Position=px(28,63),Size=px(422,1),BorderSizePixel=0,BackgroundColor3=rgb(48,66,90)})
        label(heading,28,79,422,33,22,white,true)
        local body=element("ScrollingFrame",box,{
            Position=px(28,123),Size=px(422,height-202),BackgroundTransparency=1,
            ScrollBarThickness=3,ScrollBarImageColor3=accent,BorderSizePixel=0,
            CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,
            ScrollingDirection=Enum.ScrollingDirection.Y
        })
        element("TextLabel",body,{
            Name="Description",Text=message,BackgroundTransparency=1,TextColor3=muted,
            Font=Enum.Font.Gotham,TextSize=16,LineHeight=1.18,TextWrapped=true,RichText=false,
            TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
            Size=UDim2.new(1,-9,0,0),AutomaticSize=Enum.AutomaticSize.Y
        })
        local function button(title,x,width,primary,click)
            local b=element("TextButton",box,{
                Name=primary and "Primary" or "Cancel",Text=title,Size=px(width,46),Position=px(x,height-69),
                BackgroundColor3=primary and accent or rgb(37,51,73),BorderSizePixel=0,
                TextColor3=primary and rgb(13,28,44) or white,
                Font=Enum.Font.GothamBold,TextSize=16,AutoButtonColor=true,Modal=true
            })
            rounded(b,12)
            b.Activated:Connect(function()
                if display==root then click() end
            end)
        end
        if mode=="consent" then
            consentWindow = root
            button("Отказаться",28,150,false,function() if choice==nil then choice=false end end)
            button(remember and "Разрешить и запомнить" or "Разрешить",190,260,true,function() if choice==nil then choice=true end end)
        elseif mode=="progress" then
            button("Отменить",28,422,false,function() api.stop() end)
        else
            button("Закрыть",28,422,true,hide)
        end
    end

    -- Только три фиксированных HTTPS-операции. Ответы всегда разбираются как данные.
    local function send(operation, payload)
        local opts = {
            Url=endpoint.."/v1/"..operation, Method="POST",
            Headers={["Content-Type"]="application/json",["X-Chile-App"]=channel,["X-Chile-Presence"]="2"},
            Body=httpService:JSONEncode(payload)
        }
        local response
        local adapter = type(request)=="function" and request or http_request
        if type(adapter)=="function" then
            response=adapter(opts)
        else
            response=httpService:RequestAsync(opts)
        end
        if type(response)~="table" then return end
        local code=tonumber(response.StatusCode or response.status_code)
        local body=response.Body or response.body
        if type(body)~="string" or #body>4096 then return end
        local data=httpService:JSONDecode(body)
        if type(data)~="table" then return end
        if code==200 and type(data.allowed)=="boolean" then return data end
        if code==409 and data.error=="renew" then return {renew=true} end
        if code==429 then return {limited=true} end
    end
    local function leave()
        if session and sending then
            sending=false
            task.spawn(function() pcall(send,"close",session) end)
        end
    end
    local function bounded(seconds, fn)
        local finished, result=false,nil
        local deadline=os.clock()+seconds
        task.spawn(function()
            local ok,v=pcall(fn)
            if ok then result=v end
            finished=true
        end)
        while not finished and not api.closed and os.clock()<deadline do task.wait(0.08) end
        if finished and not api.closed then return result end
    end
    local function titleOfPlace(placeId)
        local title=bounded(4,function()
            local market=game:GetService("MarketplaceService")
            local info=market:GetProductInfoAsync(tonumber(placeId),Enum.InfoType.Asset)
            return info.Name
        end)
        if type(title)~="string" or title=="" then title=game.Name end
        if type(title)~="string" or title=="" or title=="Game" then return "Place "..placeId end
        local cut=utf8.offset(title,73)
        return cut and title:sub(1,cut-1) or title
    end
    local function exchange(op, timeout)
        if api.closed then return end
        local packet=op=="open" and profile or session
        sending=true
        return bounded(timeout,function()
            local result=send(op,packet)
            if op=="open" and api.closed and result and result.allowed then
                pcall(send,"close",session)
            end
            return result
        end)
    end
    function api.close()
        if api.closed then return end
        api.active,api.pending,api.closed=false,false,true
        if heartbeat then heartbeat:Disconnect() heartbeat=nil end
        for _,link in ipairs(exitLinks) do link:Disconnect() end
        table.clear(exitLinks)
        leave()
        if owner then owner:Destroy() owner=nil end
        hide()
    end
    function api.stop(heading, explanation)
        if api.closed then return end
        api.close()
        if api.onStop then
            local ok=pcall(api.onStop)
            if not ok then warn("CHILE PROJECT • Не удалось завершить часть очистки.") end
        end
        if heading then card(heading,explanation,"notice") end
    end
    local function denied(data)
        local reason=type(data.reason)=="string" and data.reason or "Не указана"
        local expiry=type(data.untilText)=="string" and data.untilText or "до снятия ограничения"
        api.stop("Доступ временно закрыт","Срок  ·  "..expiry.."\nПричина  ·  "..reason.."\n\nОграничение касается только скрипта "..name..".")
    end
    local function unavailable()
        api.stop("Нет связи с сервисом","Не удалось проверить доступ к "..name..". Проверь подключение к интернету и доступность HTTPS в этой среде. Затем снова запусти скрипт.")
    end
    local function watchExit()
        local function connect(signal,fn)
            if signal then table.insert(exitLinks,signal:Connect(fn)) end
        end
        local function finish()
            if not api.closed then api.stop() end
        end
        connect(players.PlayerRemoving,function(leaving)
            if leaving==player then finish() end
        end)
        connect(player.AncestryChanged,function(_,parent)
            if parent==nil then finish() end
        end)
        connect(host.Destroying,finish)
        connect(player.OnTeleport,function(state)
            if state==Enum.TeleportState.InProgress then finish() end
        end)
    end
    local function monitor()
        local last=os.clock()
        local due=last+beatInterval
        local busy=false
        heartbeat=game:GetService("RunService").Heartbeat:Connect(function()
            if not api.active then return end
            local now=os.clock()
            if now-last>=100 then unavailable() return end
            if busy or now<due then return end
            busy=true
            task.spawn(function()
                local response=exchange("beat",5)
                if response and response.renew then response=exchange("open",12) end
                if not api.active then return end
                if response and response.allowed==false then denied(response) return end
                if response and response.allowed==true then
                    last=os.clock()
                    due=last+beatInterval
                else
                    due=os.clock()+3
                end
                busy=false
            end)
        end)
    end
    -- Одно явное согласие для этих трёх скриптов, данного аккаунта и хранилища.
    local function requestConsent(uid)
        local key="CHILE_PROJECT_Consent_"..uid
        local path=key..".txt"
        local stamp="CHILE_PROJECT|telegram-v1|esp+mm2+aurora|"..endpoint.."|"..uid
        local canRead=type(readfile)=="function"
        local canSave=canRead and type(writefile)=="function"
        local sessionCache=type(shared)=="table" and shared or nil
        local function onDisk()
            if not canRead then return false end
            local ok,value=pcall(readfile,path)
            return ok and value==stamp
        end
        local function remembered()
            return onDisk() or (sessionCache and rawget(sessionCache,key)==stamp)
        end
        if remembered() then return true end
        if api.closed or not host.Parent then return false end

        -- Если другой скрипт уже спрашивает разрешение, дождаться того же решения.
        local current=host:FindFirstChild(key)
        if current and current:IsA("ScreenGui") then
            while current.Parent and host.Parent and not api.closed do task.wait(0.08) end
            return not api.closed and host.Parent~=nil and remembered()
        end
        local notice=canSave and ("Запомним согласие для @"..player.Name.." на этом устройстве.")
            or (sessionCache and "Согласие действует до выхода из игры." or "Согласие действует только на этот запуск.")
        card("Разрешить передачу данных?",
            "При каждом запуске Trident, Helmet Camera или Murder Mystery 2 владелец CHILE PROJECT и его администраторы получат в Telegram твой ник, UserId Roblox, название скрипта, режим и Place ID. Раз в 6 секунд сервис сверяет UserId и случайный ID сеанса.\n\n"..notice.." Отказ закроет только скрипт.",
            "consent",canSave)
        if not consentWindow then return false end
        consentWindow.Name=key
        while choice==nil and not api.closed and consentWindow.Parent do task.wait(0.08) end
        if choice~=true or api.closed or not consentWindow.Parent then return false end
        if canSave and pcall(writefile,path,stamp) and onDisk() then return true end
        if sessionCache and pcall(rawset,sessionCache,key,stamp) then
            return true,"Согласие сохранено до выхода из игры. При следующем входе запрос появится снова."
        end
        return true,"Сохранить согласие на устройстве не удалось. Оно действует только на этот запуск."
    end
    local function begin()
        host=player and player:WaitForChild("PlayerGui",10)
        if not host or api.closed then return false end
        local mark="CHILE_Session_"..scope
        local old=host:FindFirstChild(mark)
        if old and old:IsA("BindableEvent") then old:Fire() end
        owner=element("BindableEvent",host,{Name=mark})
        owner.Event:Connect(function() api.stop() end)
        local previous=host:FindFirstChild("CHILE_Access_"..scope)
        if previous and previous:IsA("ScreenGui") then previous:Destroy() end
        local uid=tostring(player.UserId)
        local accepted,note=requestConsent(uid)
        if not accepted or api.closed then return false end
        card("Проверяем доступ",note or "Подключение к сервису CHILE PROJECT. Это может занять несколько секунд.","progress")
        watchExit()
        local place=tostring(game.PlaceId)
        local title=titleOfPlace(place)
        if api.closed then return false end
        session={userId=uid,session=httpService:GenerateGUID(false)}
        profile={
            userId=uid,session=session.session,username=player.Name,placeId=place,title=title,consent=true
        }
        local response=exchange("open",14)
        if api.closed then return false end
        if response and response.allowed==false then denied(response) return false end
        if response and response.limited then
            api.stop("Слишком много запусков","Подожди минуту и запусти "..name.." ещё раз.")
            return false
        end
        if not response or response.allowed~=true then unavailable() return false end
        hide()
        api.active=true
        monitor()
        return true
    end
    function api.open()
        if api.active then return true end
        if api.closed or api.pending then return false end
        api.pending=true
        local ok,active=pcall(begin)
        api.pending=false
        if not ok then unavailable() return false end
        if not active then api.stop() return false end
        return api.active
    end
    return api
end)()
-- Конец проверки доступа
if not ChileAccess.open() then return end
ChileAccess.onStop = function()
    Unloaded = true
    if Window and not Window._destroyed then pcall(function() Window:Destroy() end) end
    if ChileAccess.unload then
        pcall(ChileAccess.unload)
    else
        for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        for _,g in ipairs(TRACKED) do pcall(function() g:Destroy() end) end
    end
end
local EspGui=trackGui(create("ScreenGui",{Name=rnd(),ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=998,Parent=mountTarget}))
do
    local lineMT={}
    local function apply(t)
        local f=rawget(t,"_f")
        if not (f and f.Parent) then return end
        local a,b=rawget(t,"_From"),rawget(t,"_To")
        if not (a and b) then return end
        local d=b-a
        f.Position=UDim2.fromOffset((a.X+b.X)*0.5,(a.Y+b.Y)*0.5)
        f.Size=UDim2.fromOffset(math.max(d.Magnitude,1),math.max(rawget(t,"_Thickness") or 1,1))
        f.Rotation=math.deg(math.atan2(d.Y,d.X))
    end
    local function remove(t)
        local f=rawget(t,"_f")
        if f then pcall(function() f:Destroy() end) end
    end
    lineMT.__index=function(t,k)
        if k=="Remove" then return remove end
        return rawget(t,"_"..k)
    end
    lineMT.__newindex=function(t,k,v)
        rawset(t,"_"..k,v)
        local f=rawget(t,"_f")
        if not (f and f.Parent) then return end
        if k=="Visible" then f.Visible=(v==true)
        elseif k=="Color" then f.BackgroundColor3=v
        elseif k=="Transparency" then f.BackgroundTransparency=1-(tonumber(v) or 1)
        elseif k=="From" or k=="To" or k=="Thickness" then apply(t) end
    end
    Mono.hasDrawing=(typeof(Drawing)=="table") and (pcall(function()
        local probe=Drawing.new("Line"); probe:Remove()
    end))
    if not Mono.hasDrawing then
        Fallback.note("Линии подсветки","Элементы интерфейса",
            "Библиотека Drawing недоступна. На слабых устройствах отрисовка может замедляться",
            {"Рамки","Объёмные рамки","Скелет","Линии к игрокам","Круг прицела"})
    end
    Mono.drawn={}
    function Mono.trackDraw(o) Mono.drawn[o]=true; return o end
    function Mono.dropDraw(o)
        if o==nil then return end
        Mono.drawn[o]=nil
        pcall(function() o:Remove() end)
    end
    function Mono.clearDrawn()
        for o in pairs(Mono.drawn) do pcall(function() o:Remove() end) end
        table.clear(Mono.drawn)
    end
    function Mono.newLine(thickness)
        if Mono.hasDrawing then
            local l=Drawing.new("Line"); l.Thickness=thickness; l.Transparency=1; l.Visible=false
            return Mono.trackDraw(l)
        end
        local t=setmetatable({},lineMT)
        rawset(t,"_f",create("Frame",{Name=rnd(),AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,
            BackgroundColor3=Color3.new(1,1,1),Visible=false,ZIndex=3,Parent=EspGui}))
        rawset(t,"_Thickness",thickness)
        rawset(t,"_Visible",false)
        return t
    end
end

local CRC; pcall(function() CRC=require(RS:WaitForChild("Modules"):WaitForChild("CurrentRoundClient")) end)
local function roundData(plr) return CRC and CRC.PlayerData and CRC.PlayerData[plr.Name] end
local function getHRP(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end
local function badVec(v)
    if typeof(v)~="Vector3" then return true end
    if v.X~=v.X or v.Y~=v.Y or v.Z~=v.Z then return true end
    local inf=math.huge
    if v.X==inf or v.X==-inf then return true end
    if v.Y==inf or v.Y==-inf then return true end
    if v.Z==inf or v.Z==-inf then return true end
    return false
end
local function badCF(cf)
    if typeof(cf)~="CFrame" then return true end
    local p=cf.Position
    if badVec(p) then return true end
    if math.abs(p.X)>1e6 or math.abs(p.Y)>1e6 or math.abs(p.Z)>1e6 then return true end
    return false
end
local function charHasWeapon(ch,kind)
    for _,t in ipairs(ch:GetChildren()) do
        if t:IsA("Tool") then
            if kind=="Gun" and (t.Name=="Gun" or t:FindFirstChild("Shoot")) then return true end
            if kind=="Knife" and (t.Name=="Knife" or t:FindFirstChild("Events")) then return true end
        end
    end
    return false
end
local CollectionService=game:GetService("CollectionService")
function Mono.refreshTags()
    for _,tag in ipairs({"Weapon_Gun","Weapon_Knife"}) do
        local m=Mono.tagOwners[tag]
        if m then table.clear(m) else m={}; Mono.tagOwners[tag]=m end
        for _,t in ipairs(CollectionService:GetTagged(tag)) do
            local par=t.Parent
            if par then m[par]=true end
        end
    end
end
Mono.refreshTags()
local function playerHasTagged(plr,tag)
    local m=Mono.tagOwners[tag]; if not m then return false end
    local ch=plr.Character
    if ch and m[ch] then return true end
    local bp=plr:FindFirstChildOfClass("Backpack")
    if bp and m[bp] then return true end
    return false
end
local function computeRole(plr)
    local d=roundData(plr)
    local r=d and d.Role
    if r=="Murderer" then return "Murderer" end
    if r=="Sheriff" or r=="Hero" then return r end
    local ch=plr.Character
    if playerHasTagged(plr,"Weapon_Gun") or (ch and charHasWeapon(ch,"Gun")) then return "Hero" end
    if playerHasTagged(plr,"Weapon_Knife") or (ch and charHasWeapon(ch,"Knife")) then return "Murderer" end
    return r or "Innocent"
end
local function computeAlive(plr)
    local d=roundData(plr); if d and d.Dead==true then return false end
    local ch=plr.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    return ch and hum and hum.Health>0 and getHRP(ch)
end
local CACHE_TTL=0.05
local roleCache,aliveCache,cacheStamp={},{},0
local function sweepCaches()
    local now=os.clock()
    if now-cacheStamp>CACHE_TTL then
        table.clear(roleCache); table.clear(aliveCache); cacheStamp=now
        Mono.refreshTags()
    end
    if now-(Mono.rosterAt or 0)>2 then
        Mono.rosterAt=now
        Mono.refreshPlrs()
    end
end
local function roleOf(plr)
    sweepCaches()
    local v=roleCache[plr]
    if v==nil then v=computeRole(plr); roleCache[plr]=v end
    return v
end
local function alive(plr)
    sweepCaches()
    local v=aliveCache[plr]
    if v==nil then v=computeAlive(plr) or false; aliveCache[plr]=v end
    return v
end
function Mono.hasBody(plr)
    local ch=plr.Character
    if not ch then return nil end
    local hum=ch:FindFirstChildOfClass("Humanoid")
    if not (hum and hum.Health>0) then return nil end
    local hrp=ch:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    return ch,hum,hrp
end
local function myRole() return roleOf(LocalPlayer) end
local function isGunRole(role) return role=="Sheriff" or role=="Hero" end
local function isEnemyOf(myrole,role)
    if myrole=="Murderer" then return true end
    if isGunRole(myrole) then return role=="Murderer" end
    return false
end
function Mono.refreshPlrs()
    local ok,list=pcall(function() return Players:GetPlayers() end)
    if ok and type(list)=="table" then Mono.plrs=list end
end
Mono.refreshPlrs()
bind(Players.PlayerAdded,Mono.refreshPlrs)
bind(Players.PlayerRemoving,function()
    task.defer(Mono.refreshPlrs)
end)
local function findMurderer() for _,p in ipairs(Mono.plrs) do if roleOf(p)=="Murderer" then return p end end end
local function findWeapon(n) local ch=LocalPlayer.Character; local bp=LocalPlayer:FindFirstChildOfClass("Backpack"); return (ch and ch:FindFirstChild(n)) or (bp and bp:FindFirstChild(n)) end
local function equip(tool) local ch=LocalPlayer.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid"); if tool and hum and tool.Parent~=ch then pcall(function() hum:EquipTool(tool) end) end end

function Mono.aimPointFor(p)
    local ch=p and p.Character; local hrp=ch and getHRP(ch); if not hrp then return end
    local part=ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or hrp
    return part.Position
end
Mono.WALL_BACKOFF=0.6

local KNIFE_PARTS={"HumanoidRootPart","UpperTorso","LowerTorso","Torso","Head"}
local function knifeKill(ev,targetChar)
    if not (ev and targetChar) then return end
    local ht=ev:FindFirstChild("HandleTouched"); local ks=ev:FindFirstChild("KnifeStabbed")
    if not ht then return end
    if ks then ks:FireServer() end
    for _,pn in ipairs(KNIFE_PARTS) do
        local part=targetChar:FindFirstChild(pn)
        if part then ht:FireServer(part) return end
    end
end
Mono.SNAP_HEIGHT=5
Mono.GUN_COOLDOWN=3.25
Mono.SNAP_COOLDOWN=3.25
Mono.snapAt=-10
local snapping=false
function Mono.gunOrigin()
    local ch=LocalPlayer.Character
    local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local att=hrp:FindFirstChild("GunRaycastAttachment")
    if att then return att.WorldCFrame end
    return hrp.CFrame
end

function Mono.aimPoint(ch)
    local part=ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso")
        or ch:FindFirstChild("Torso") or ch:FindFirstChild("Head")
    return part and part.Position
end

function Mono.gunBusy(lead)
    local gun=findWeapon("Gun")
    if not gun then return false end
    if os.clock()-Mono.snapAt<Mono.GUN_COOLDOWN-(lead or 0) then return true end
    return false
end
do
    local cs=RS:FindFirstChild("ClientServices")
    local ws=cs and cs:FindFirstChild("WeaponService")
    local gf=ws and ws:FindFirstChild("GunFired")
    if gf and gf:IsA("RemoteEvent") then
        bind(gf.OnClientEvent,function(handle)
            local ch=LocalPlayer.Character
            if ch and typeof(handle)=="Instance" and handle:IsDescendantOf(ch) then
                local rt=os.clock()-Mono.snapAt
                if rt>0 and rt<1.5 then Mono.shotLag=(Mono.shotLag or 0.08)*0.7+rt*0.3 end
                Mono.snapAt=os.clock()
            end
        end)
    end
end

local function snapShot(target)
    if snapping then return false end
    local lagT=math.clamp(Mono.shotLag or 0.08,0.03,0.25)
    local preLock=math.clamp(lagT*1.5,0.12,0.35)
    if Mono.gunBusy(preLock) then return false end
    local gun=findWeapon("Gun"); if not gun then return false end
    local shoot=gun:FindFirstChild("Shoot"); if not shoot then return false end
    local myHrp=getHRP(LocalPlayer.Character)
    local tChar=target and target.Character
    local tHrp=tChar and getHRP(tChar)
    if not (myHrp and tHrp and Mono.canAct()) then return false end
    snapping=true

    local home=myHrp.CFrame
    local homeVel=myHrp.AssemblyLinearVelocity
    local myHum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    local homeState=myHum and myHum:GetState() or nil
    local fired=false

    pcall(function()
        equip(gun)
        local deadline=os.clock()+0.4
        while os.clock()<deadline do
            local h=getHRP(LocalPlayer.Character)
            if h and h:FindFirstChild("GunRaycastAttachment") then break end
            RunService.Heartbeat:Wait()
        end

        Mono.markSelfTP()
        local aim=Mono.aimPoint(tChar)
        if not aim then return end
        local side=home.Position-aim
        side=Vector3.new(side.X,0,side.Z)
        if side.Magnitude<0.5 then
            local lv=tHrp.CFrame.LookVector
            side=Vector3.new(lv.X,0,lv.Z)
        end
        if side.Magnitude<0.5 then side=Vector3.new(0,0,1) end
        side=side.Unit
        local rp=RaycastParams.new()
        rp.FilterType=Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances={tChar,LocalPlayer.Character}
        if workspace:Raycast(aim,side*Mono.SNAP_HEIGHT,rp) then side=-side end
        local relOff=side*Mono.SNAP_HEIGHT

        local chest=aim
        local function lockOn(dur)
            local t0=os.clock()
            repeat
                local h=getHRP(LocalPlayer.Character)
                local tr=target.Character and getHRP(target.Character)
                if not (h and tr) then return false end
                if Mono.teleporting() then return false end
                local nxt=Mono.aimPoint(target.Character)
                if nxt and (nxt-chest).Magnitude>60 then return false end
                chest=nxt or chest
                h.CFrame=CFrame.new(chest+relOff,chest)
                h.AssemblyLinearVelocity=Vector3.zero
                h.AssemblyAngularVelocity=Vector3.zero
                Mono.markSelfTP()
                RunService.Heartbeat:Wait()
            until os.clock()-t0>=dur
            return true
        end

        if not lockOn(preLock) then return end

        local origin=Mono.gunOrigin()
        if origin then
            local tr2=target.Character and getHRP(target.Character)
            local vel=tr2 and tr2.AssemblyLinearVelocity or Vector3.zero
            shoot:FireServer(origin,CFrame.new(chest+vel*lagT))
            Mono.snapAt=os.clock()
            fired=true
            lockOn(math.clamp(lagT*2,0.16,0.5))
        end
    end)

    RunService.Heartbeat:Wait()
    Mono.markSelfTP()
    local h3=getHRP(LocalPlayer.Character)
    if h3 then
        h3.CFrame=home
        h3.AssemblyLinearVelocity=homeVel
        h3.AssemblyAngularVelocity=Vector3.zero
    end
    local hum3=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum3 then
        if homeState and homeState~=Enum.HumanoidStateType.Dead then
            pcall(function() hum3:ChangeState(homeState) end)
        else
            pcall(function() hum3:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        end
        pcall(function() hum3:Move(hum3.MoveDirection,false) end)
    end
    snapping=false
    return fired
end
local function enemies()
    local role=myRole(); local list={}
    if isGunRole(role) then local m=findMurderer(); if m and alive(m) then table.insert(list,m) end
    else for _,p in ipairs(Mono.plrs) do if p~=LocalPlayer and alive(p) then table.insert(list,p) end end end
    return list,role
end
local function fovTarget()
    local mr=myRole()
    local center=Mono.aimViewport(); local best,bd
    for _,p in ipairs(Mono.plrs) do
        if p~=LocalPlayer and alive(p) then
            local pr=roleOf(p)
            if isEnemyOf(mr,pr) or pr=="Murderer" then
                local hrp=getHRP(p.Character)
                if hrp then
                    local v,on=Camera:WorldToViewportPoint(hrp.Position)
                    if on and v.Z>0 then
                        local d=(Vector2.new(v.X,v.Y)-center).Magnitude
                        if d<=aimFov and (not bd or d<bd) then bd,best=d,p end
                    end
                end
            end
        end
    end
    return best
end

task.spawn(function() while not isDead() do
  local okLoop,errLoop=pcall(function()
    if flags.autoKill then
        local list,role=enemies()
        if role=="Murderer" then
            local knife=findWeapon("Knife"); local ev=knife and knife:FindFirstChild("Events")
            if ev then equip(knife)
                for _,tgt in ipairs(list) do
                    if not flags.autoKill then break end
                    knifeKill(ev,tgt.Character)
                end
            end
            task.wait(0.05)
        elseif isGunRole(role) then
            local m=list[1]
            if m and alive(m) then snapShot(m) end
            task.wait(0.05)
        else task.wait(0.1) end
    else task.wait(0.08) end
  end)
  if not okLoop then warn("[CHILE PROJECT] Ошибка автоатаки — "..tostring(errLoop)); task.wait(0.25) end
end end)
local FovCircle=create("Frame",{Name=rnd(),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(240,240),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,Parent=EspGui},
    {create("UICorner",{CornerRadius=UDim.new(1,0)}),create("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1.5,Transparency=0.25})})
bind(RunService.RenderStepped,function()
    if flags.showFov and (flags.aimbot or flags.silentAim) then
        FovCircle.Visible=true; FovCircle.Size=UDim2.fromOffset(aimFov*2,aimFov*2); local mp=Mono.mouseGui(); FovCircle.Position=UDim2.fromOffset(mp.X,mp.Y)
    else FovCircle.Visible=false end
    if flags.aimbot or Mono.mobAim then
        local t=fovTarget()
        if t then local th=t.Character:FindFirstChild("Head") or getHRP(t.Character)
            if th then Camera.CFrame=Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position,th.Position),0.45) end end
    end
end)
local silentAimPos
local function crosshairAnyPlayerPos(radius)
    local center=Mono.aimViewport()
    local best,bd
    for _,p in ipairs(Mono.plrs) do
        if p~=LocalPlayer and alive(p) then
            local ch=p.Character; local hrp=getHRP(ch)
            if hrp then
                local sp=Camera:WorldToViewportPoint(hrp.Position)
                if sp.Z>0 then
                    local d=(Vector2.new(sp.X,sp.Y)-center).Magnitude
                    if d<=radius and (not bd or d<bd) then
                        bd=d
                        best=p
                    end
                end
            end
        end
    end
    return best and Mono.aimPointFor(best) or nil
end
Mono.SILENT_HOLD=1.8
function Mono.crosshairPlayer(radius)
    local center=Mono.aimViewport()
    local best,bd
    for _,p in ipairs(Mono.plrs) do
        if p~=LocalPlayer and alive(p) then
            local hrp=getHRP(p.Character)
            if hrp then
                local sp=Camera:WorldToViewportPoint(hrp.Position)
                if sp.Z>0 then
                    local d=(Vector2.new(sp.X,sp.Y)-center).Magnitude
                    if d<=radius and (not bd or d<bd) then bd=d; best=p end
                end
            end
        end
    end
    return best
end
local function computeSilentTarget()
    if myRole()~="Murderer" then Mono.silentPlr=nil return nil end
    local p=Mono.crosshairPlayer(aimFov)
    if p then
        Mono.silentPlr=p
        Mono.silentAt=os.clock()
        return Mono.aimPointFor(p)
    end
    local last=Mono.silentPlr
    if last and os.clock()-(Mono.silentAt or -10)<Mono.SILENT_HOLD and alive(last) then
        local held=Mono.aimPointFor(last)
        if held then return held end
    end
    Mono.silentPlr=nil
    return nil
end
local function aimRay()
    local c=Mono.aimCenter()
    return Camera:ViewportPointToRay(c.X,c.Y)
end
local function wallAimPos()
    local ray=aimRay()
    local origin,dir=ray.Origin,ray.Direction.Unit
    local far=origin+dir*300
    local chars={}
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LocalPlayer and alive(p) and p.Character then chars[#chars+1]=p.Character end
    end
    if #chars==0 then return nil,far end
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Include
    params.FilterDescendantsInstances=chars
    local hit=workspace:Raycast(origin,dir*300,params)
    if hit then return hit.Position,far end
    return crosshairAnyPlayerPos(aimFov),far
end
local wallSnapPos, wallFarPos, myHrpPos
bind(RunService.Heartbeat,function()
    silentAimPos = flags.silentAim and computeSilentTarget() or nil
    if flags.knifeWalls or flags.gunWalls then
        wallSnapPos, wallFarPos = wallAimPos()
    else
        wallSnapPos, wallFarPos = nil, nil
    end
    local h=getHRP(LocalPlayer.Character); myHrpPos = h and h.Position or nil
end)
Mono.hookOk=pcall(function()
    if typeof(hookmetamethod)~="function" or typeof(newcclosure)~="function"
        or typeof(checkcaller)~="function" or typeof(getnamecallmethod)~="function" then
        error("Перехват __namecall недоступен")
    end
    local oldNamecall
    oldNamecall=hookmetamethod(game,"__namecall",newcclosure(function(self,...)
        if not Unloaded and not checkcaller() and getnamecallmethod()=="FireServer" then
            local nm=self.Name
            if nm=="Shoot" or nm=="KnifeThrown" then
                if nm=="Shoot" and flags.silentAim and not snapping and not Mono.gunBusy()
                    and os.clock()-Mono.snapAt>=Mono.SNAP_COOLDOWN and isGunRole(myRole()) then
                    local ft=fovTarget()
                    if ft then
                        task.spawn(function() snapShot(ft) end)
                        return
                    end
                end
                local walls=(nm=="Shoot" and flags.gunWalls) or (nm=="KnifeThrown" and flags.knifeWalls)
                if nm=="KnifeThrown" and flags.instantKnife and os.clock()-instantFiredAt<0.6 then
                    return
                end
                local silent=flags.silentAim and silentAimPos
                local wallTarget
                if walls then
                    if nm=="Shoot" then wallTarget=wallSnapPos
                    else wallTarget=wallSnapPos or wallFarPos end
                end
                local retarget=(silent and silentAimPos) or wallTarget or nil
                if retarget then
                    local n=select("#",...)
                    if n>=2 then
                        local a={...}
                        if typeof(a[2])=="CFrame" then
                            if retarget then a[2]=CFrame.new(retarget) end
                            if walls and retarget and myHrpPos and typeof(a[1])=="CFrame" then
                                local tp=a[2].Position
                                local d=tp-myHrpPos
                                d=(d.Magnitude>0.1) and d.Unit or Vector3.new(0,0,-1)
                                a[1]=CFrame.new(tp-d*Mono.WALL_BACKOFF,tp)
                            end
                            return oldNamecall(self,table.unpack(a,1,n))
                        end
                    end
                end
            end
        end
        return oldNamecall(self,...)
    end))
end)

local WeaponService
pcall(function() WeaponService=require(RS:WaitForChild("ClientServices"):WaitForChild("WeaponService")) end)
local function gameAimCFrame()
    if WeaponService then
        local ok,cf=pcall(function() return WeaponService:GetMouseTargetCFrame() end)
        if ok and typeof(cf)=="CFrame" then return cf end
    end
    local ray=aimRay()
    return CFrame.new(ray.Origin+ray.Direction.Unit*300)
end
if not Mono.hookOk then
    Fallback.note("Перенаправление","Прямое действие",
        "Среда не поддерживает перехват __namecall. Применяется запасной режим",
        {"Скрытое наведение","Выстрел сквозь стены","Нож сквозь стены","Мгновенный бросок"})
    bind(UserInputService.InputBegan,function(input,processed)
        if processed or isDead() then return end
        local it=input.UserInputType
        if it~=Enum.UserInputType.MouseButton1 and it~=Enum.UserInputType.Touch then return end
        if not (flags.gunWalls or flags.knifeWalls or flags.silentAim) then return end
        task.spawn(function()
            local ch=LocalPlayer.Character
            if not (ch and Mono.canAct()) then return end
            local mine=getHRP(ch); if not mine then return end
            local gun=ch:FindFirstChild("Gun")
            if gun and gun:FindFirstChild("Shoot") then
                if Mono.gunBusy() then return end
                if flags.silentAim and isGunRole(myRole()) then
                    local ft=fovTarget()
                    if ft then snapShot(ft) return end
                end
                if flags.gunWalls then
                    local snap=wallAimPos()
                    if snap then
                        local d=snap-mine.Position
                        d=(d.Magnitude>0.1) and d.Unit or Vector3.new(0,0,-1)
                        pcall(function() gun.Shoot:FireServer(CFrame.new(snap-d*2,snap),CFrame.new(snap)) end)
                    end
                end
                return
            end
            local knife=ch:FindFirstChild("Knife")
            local ev=knife and knife:FindFirstChild("Events")
            local thrown=ev and ev:FindFirstChild("KnifeThrown")
            if thrown and (flags.knifeWalls or flags.silentAim) then
                local snap=(flags.silentAim and crosshairAnyPlayerPos(aimFov)) or wallAimPos()
                if snap then
                    local d=snap-mine.Position
                    d=(d.Magnitude>0.1) and d.Unit or Vector3.new(0,0,-1)
                    local h2=knife:FindFirstChild("Handle")
                    local o2
                    if flags.knifeWalls or not h2 then
                        o2=CFrame.new(snap-d*Mono.WALL_BACKOFF,snap)
                    else
                        o2=h2.CFrame
                    end
                    pcall(function() thrown:FireServer(o2,CFrame.new(snap)) end)
                end
            end
        end)
    end)
end

local function throwKnifeNow(ignoreCooldown)
    local ch=LocalPlayer.Character
    if not ch then return false end
    local knife=ch:FindFirstChild("Knife")
    if not knife then
        local bp=LocalPlayer:FindFirstChild("Backpack")
        local stowed=bp and bp:FindFirstChild("Knife")
        if stowed then
            local hum=ch:FindFirstChildOfClass("Humanoid")
            if hum then pcall(function() hum:EquipTool(stowed) end) end
            knife=ch:FindFirstChild("Knife") or stowed
        end
    end
    if not knife then return false end
    local ev=knife:FindFirstChild("Events")
    local thrown=ev and ev:FindFirstChild("KnifeThrown")
    if not thrown then return false end
    if knife:GetAttribute("Disabled")==true then return false end
    if not ignoreCooldown then
        local cd=2*(tonumber(knife:GetAttribute("ThrowSpeed")) or 1)
        if os.clock()-instantFiredAt<cd then return false end
    end
    local target=silentAimPos
    if not target then
        if flags.knifeWalls then
            local snap,far=wallAimPos()
            target=snap or far
        else
            target=gameAimCFrame().Position
        end
    end
    if not target then return false end
    local hrp=getHRP(ch); if not hrp then return false end
    local d=target-hrp.Position
    d=(d.Magnitude>0.1) and d.Unit or Vector3.new(0,0,-1)
    instantFiredAt=os.clock()
    local handle=knife:FindFirstChild("Handle")
    local origin
    if flags.knifeWalls or not handle then
        origin=CFrame.new(target-d*Mono.WALL_BACKOFF,target)
    else
        origin=handle.CFrame
    end
    thrown:FireServer(origin,CFrame.new(target))
    return true
end
bind(UserInputService.InputBegan,function(input,gpe)
    if gpe then return end
    if input.UserInputType~=Enum.UserInputType.MouseButton2 then return end
    if flags.instantKnife then throwKnifeNow(false) end
end)
task.spawn(function()
    local ok,act=pcall(function()
        local ic=LocalPlayer:WaitForChild("PlayerGui",10):WaitForChild("InputContext",10)
        return ic:WaitForChild("GameplayContext",10):WaitForChild("Throw",10)
    end)
    if ok and act then
        pcall(function()
            bind(act.Pressed,function()
                if flags.instantKnife then throwKnifeNow(false) end
            end)
        end)
    end
end)

local controlModule
local function getControls()
    if not controlModule then
        pcall(function()
            controlModule=require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
        end)
    end
    return controlModule
end
local lastJumpAt=-10
local flyBV,flyBG
local function startFly() local ch=LocalPlayer.Character; local hrp=getHRP(ch); local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) then return end; hum.PlatformStand=true; Mono.wantPS=true
    flyBV=create("BodyVelocity",{MaxForce=Vector3.new(1,1,1)*9e9,P=9e4,Velocity=Vector3.zero,Parent=hrp})
    flyBG=create("BodyGyro",{MaxTorque=Vector3.new(1,1,1)*9e9,P=9e4,CFrame=hrp.CFrame,Parent=hrp}) end
local function stopFly() local ch=LocalPlayer.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand=false end; Mono.wantPS=false; if flyBV then flyBV:Destroy();flyBV=nil end; if flyBG then flyBG:Destroy();flyBG=nil end end
bind(RunService.RenderStepped,function()
    if not flags.fly or not flyBV then return end
    local hrp=getHRP(LocalPlayer.Character); if not hrp then return end
    local dir=Vector3.zero; local look,right=Camera.CFrame.LookVector,Camera.CFrame.RightVector
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir+=look end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir-=look end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir+=right end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir-=right end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) or Mono.mobUp then dir+=Vector3.new(0,1,0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or Mono.mobDown then dir-=Vector3.new(0,1,0) end
    if dir.Magnitude==0 then
        local c=getControls()
        local mv=c and c:GetMoveVector()
        if mv and mv.Magnitude>0 then dir=dir+(look*(-mv.Z))+(right*mv.X) end
    end
    if os.clock()-lastJumpAt<0.25 then dir+=Vector3.new(0,1,0) end
    flyBV.Velocity=(dir.Magnitude>0 and dir.Unit or Vector3.zero)*flags.flySpeed; flyBG.CFrame=Camera.CFrame
end)
do
    local TOUCH_ONLY=UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local pad,btns=nil,{}
    local function build()
        local gui=trackGui(create("ScreenGui",{Name=rnd(),ResetOnSpawn=false,IgnoreGuiInset=false,
            DisplayOrder=999,Parent=mountTarget}))
        pad=create("Frame",{Name=rnd(),AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-20,1,-150),
            Size=UDim2.fromOffset(70,252),BackgroundTransparency=1,Visible=false,Parent=gui})
        local grip=create("Frame",{Name=rnd(),Size=UDim2.fromOffset(70,18),BackgroundColor3=Color3.fromRGB(19,19,21),
            BackgroundTransparency=0.25,BorderSizePixel=0,Parent=pad},
            {create("UICorner",{CornerRadius=UDim.new(1,0)}),
             create("Frame",{Name=rnd(),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
                Size=UDim2.fromOffset(26,2),BackgroundColor3=Color3.fromRGB(150,150,155),
                BackgroundTransparency=0.3,BorderSizePixel=0},{create("UICorner",{CornerRadius=UDim.new(1,0)})})})
        local function pill(y,glyph,set)
            local b=create("TextButton",{Name=rnd(),Position=UDim2.fromOffset(0,y),Size=UDim2.fromOffset(70,70),
                BackgroundColor3=Color3.fromRGB(19,19,21),BackgroundTransparency=0.15,AutoButtonColor=false,
                Text=glyph,TextColor3=Color3.fromRGB(238,238,240),TextSize=27,Font=Enum.Font.GothamMedium,
                Visible=false,Parent=pad},
                {create("UICorner",{CornerRadius=UDim.new(1,0)}),
                 create("UIStroke",{Color=Color3.fromRGB(72,72,76),Thickness=1,Transparency=0.35})})
            b.InputBegan:Connect(function(i)
                if i.UserInputType==Enum.UserInputType.Touch then set(true); b.BackgroundTransparency=0 end
            end)
            b.InputEnded:Connect(function(i)
                if i.UserInputType==Enum.UserInputType.Touch then set(false); b.BackgroundTransparency=0.15 end
            end)
            return b
        end
        btns.up=pill(26,"▲",function(v) Mono.mobUp=v end)
        btns.down=pill(117,"▼",function(v) Mono.mobDown=v end)
        btns.aim=pill(208,"◎",function(v) Mono.mobAim=v end)

        local drag,startPos,startIn=false,nil,nil
        grip.InputBegan:Connect(function(i)
            if i.UserInputType==Enum.UserInputType.Touch then
                drag=true; startPos=pad.Position; startIn=i.Position
            end
        end)
        grip.InputEnded:Connect(function(i)
            if i.UserInputType==Enum.UserInputType.Touch then drag=false end
        end)
        bind(UserInputService.InputChanged,function(i)
            if drag and i.UserInputType==Enum.UserInputType.Touch and startPos then
                local d=i.Position-startIn
                pad.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,
                    startPos.Y.Scale,startPos.Y.Offset+d.Y)
            end
        end)
    end

    local last=0
    bind(RunService.Heartbeat,function()
        if not TOUCH_ONLY then return end
        local now=os.clock()
        if now-last<0.25 then return end
        last=now
        local wantFly=flags.fly and true or false
        local wantAim=flags.aimbot and true or false
        if not (wantFly or wantAim) then
            if pad then pad.Visible=false end
            Mono.mobUp,Mono.mobDown,Mono.mobAim=false,false,false
            return
        end
        if not pad then build() end
        btns.up.Visible=wantFly
        btns.down.Visible=wantFly
        btns.aim.Visible=wantAim
        btns.aim.Position=UDim2.fromOffset(0,wantFly and 208 or 26)
        pad.Size=UDim2.fromOffset(70,26+(wantFly and 182 or 0)+(wantAim and 70 or 0))
        pad.Visible=true
    end)
end

local charParts,charPartsFor={},nil
local function refreshCharParts(ch)
    charParts={}
    if Mono.cpConn then Mono.cpConn:Disconnect(); Mono.cpConn=nil end
    if not ch then charPartsFor=nil return end
    for _,p in ipairs(ch:GetDescendants()) do
        if p:IsA("BasePart") then charParts[#charParts+1]=p end
    end
    charPartsFor=ch
    Mono.cpConn=ch.DescendantAdded:Connect(function(d)
        if ch==charPartsFor and d:IsA("BasePart") then charParts[#charParts+1]=d end
    end)
    table.insert(conns,Mono.cpConn)
end
local function getCharParts(ch)
    if ch~=charPartsFor then refreshCharParts(ch) end
    return charParts
end
bind(LocalPlayer.CharacterAdded,function(ch)
    task.defer(function() refreshCharParts(ch) end)
end)
if LocalPlayer.Character then refreshCharParts(LocalPlayer.Character) end
local function uncollide(ch)
    for _,p in ipairs(getCharParts(ch)) do
        if p.Parent and p.CanCollide then p.CanCollide=false; Mono.unclip[p]=true end
    end
end
function Mono.recollide(hum,force)
    if (not force) and (flags.noclip or flinging or Mono.wantNoclip) then return end
    for p in pairs(Mono.unclip) do
        if p.Parent then p.CanCollide=true end
    end
    table.clear(Mono.unclip)
    if hum then
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
end

bind(RunService.Stepped,function()
    if flinging and os.clock()-(Mono.flingAt or 0)>(flags.flingSeconds or 3)+8 then flinging=false end
    if not (flags.noclip or flinging or Mono.wantNoclip) then
        if next(Mono.unclip) then
            Mono.recollide(LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"))
        end
        return
    end
    local ch=LocalPlayer.Character; if not ch then return end
    uncollide(ch)
end)
bind(UserInputService.JumpRequest,function() lastJumpAt=os.clock() if flags.infJump then local hum=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end end)

local origMaxZoom=LocalPlayer.CameraMaxZoomDistance
local function setUnlockCam(on) pcall(function() LocalPlayer.CameraMaxZoomDistance=on and 10000 or origMaxZoom end) end
local camCams,origOccUpdate
local function getCams()
    if camCams then return camCams end
    if os.clock()-(Mono.camTryAt or -10)<2 then return nil end
    Mono.camTryAt=os.clock()
    pcall(function() camCams=require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras() end)
    return camCams
end
local function setCamThruWalls(on)
    if Mono.camThru==on then return end
    Mono.camThru=on
    local cams=getCams(); if not cams then Mono.camThru=nil return end
    local occ=cams.activeOcclusionModule; if not (occ and occ.Update) then return end
    if on and not occ.__monoHook then
        origOccUpdate=occ.Update; occ.__monoHook=true
        occ.Update=function(_,_,desiredCF,desiredFocus) return desiredCF,desiredFocus end
    elseif (not on) and occ.__monoHook then
        occ.Update=origOccUpdate; occ.__monoHook=false
    end
end
bind(RunService.Heartbeat,function()
    if flags.unlockCam and LocalPlayer.CameraMaxZoomDistance<9999 then setUnlockCam(true) end
    setCamThruWalls(flags.unlockCam and flags.noclip)
end)

local espStore={}
Mono.TextService=game:GetService("TextService")
Mono.nameHidden=setmetatable({},{__mode="k"})
function Mono.setRobloxNames(hide)
    for _,p in ipairs(Mono.plrs) do
        if p~=LocalPlayer then
            local hum=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                if hide then
                    if Mono.nameHidden[hum]==nil then
                        Mono.nameHidden[hum]={hum.DisplayDistanceType,hum.HealthDisplayDistance,hum.NameDisplayDistance}
                    end
                    if hum.DisplayDistanceType~=Enum.HumanoidDisplayDistanceType.None then
                        hum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
                    end
                else
                    local o=Mono.nameHidden[hum]
                    if o then
                        pcall(function()
                            hum.DisplayDistanceType=o[1]
                            hum.HealthDisplayDistance=o[2]
                            hum.NameDisplayDistance=o[3]
                        end)
                        Mono.nameHidden[hum]=nil
                    end
                end
            end
        end
    end
end

local function clearEsp(plr) local e=espStore[plr]; if not e then return end
    if e.hl then e.hl:Destroy() end; if e.bb then e.bb:Destroy() end; espStore[plr]=nil end
function Mono.espRole(plr)
    local d=roundData(plr)
    if d and d.Dead==true then return "Innocent" end
    return roleOf(plr)
end
local function espColor(role) if not flags.espRoleTags then return Color3.fromRGB(214,214,220) end
    if role=="Murderer" then return Color3.fromRGB(255,80,80) elseif isGunRole(role) then return Color3.fromRGB(90,150,255) else return Color3.fromRGB(95,225,125) end end
local function tagOf(role) return role=="Murderer" and "[У]" or isGunRole(role) and "[Ш]" or "[М]" end
local guiRects={}
function Mono.addRect(o)
    if not (o and o.Visible and o.AbsoluteSize.X>1 and o.AbsoluteSize.Y>1) then return end
    if o:IsA("Frame") and o.BackgroundTransparency>=1 then
        for _,c in ipairs(o:GetChildren()) do
            if c:IsA("GuiObject") then Mono.addRect(c) end
        end
        return
    end
    local p,s=o.AbsolutePosition,o.AbsoluteSize
    local oy=p.Y+Mono.guiIns
    Mono.guiN=Mono.guiN+1
    local r=guiRects[Mono.guiN]
    if r then r[1],r[2],r[3],r[4]=p.X,oy,p.X+s.X,oy+s.Y
    else guiRects[Mono.guiN]={p.X,oy,p.X+s.X,oy+s.Y} end
end
local function refreshGuiRects(force)
    local now=os.clock()
    if not force and now-Mono.guiT<0.1 then return end
    Mono.guiT=now
    Mono.guiIns=GuiService:GetGuiInset().Y
    Mono.guiN=0
    local sg=Window and Window.gui
    if sg then
        for _,c in ipairs(sg:GetChildren()) do
            if c:IsA("GuiObject") then Mono.addRect(c) end
        end
    end
end
local function pointBlocked(x,y)
    for i=1,Mono.guiN do
        local r=guiRects[i]
        if x>=r[1] and x<=r[3] and y>=r[2] and y<=r[4] then return true end
    end
    return false
end
local function rectBlocked(x1,y1,x2,y2)
    for i=1,Mono.guiN do
        local r=guiRects[i]
        if x1<=r[3] and x2>=r[1] and y1<=r[4] and y2>=r[2] then return true end
    end
    return false
end
local function ensureEsp(plr) if espStore[plr] then return espStore[plr] end
    local e={}
    e.hl=create("Highlight",{Name=rnd(),FillTransparency=1,OutlineTransparency=0,Enabled=false,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Parent=EspGui})
    e.bb=create("BillboardGui",{Name=rnd(),Size=UDim2.fromOffset(198,40),AlwaysOnTop=true,Enabled=false,
        StudsOffsetWorldSpace=Vector3.new(0,3.2,0),Parent=EspGui})

    e.scale=create("UIScale",{Scale=1,Parent=e.bb})
    e.card=create("Frame",{Name=rnd(),AnchorPoint=Vector2.new(0.5,1),Position=UDim2.fromScale(0.5,1),
        Size=UDim2.fromOffset(198,32),BackgroundColor3=Color3.fromRGB(16,16,18),BackgroundTransparency=0.2,
        BorderSizePixel=0,Parent=e.bb},
        {create("UICorner",{CornerRadius=UDim.new(0,10)}),
         create("UIGradient",{Rotation=90,
             Transparency=NumberSequence.new({
                 NumberSequenceKeypoint.new(0,0.04),
                 NumberSequenceKeypoint.new(1,0.28)})})})
    e.edge=create("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.75,
        ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=e.card})

    e.avatar=create("ImageLabel",{Name=rnd(),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),
        Size=UDim2.fromOffset(22,22),BackgroundColor3=Color3.fromRGB(38,38,44),BackgroundTransparency=0.25,
        ScaleType=Enum.ScaleType.Fit,Image="",Parent=e.card},
        {create("UICorner",{CornerRadius=UDim.new(0,6)})})

    e.name=create("TextLabel",{Name=rnd(),BackgroundTransparency=1,AnchorPoint=Vector2.new(0,0.5),
        Position=UDim2.new(0,36,0.5,0),Size=UDim2.new(1,-116,0,15),Font=Enum.Font.SourceSansBold,TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
        Text="",TextColor3=Color3.fromRGB(255,255,255),Parent=e.card})

    e.sub=create("TextLabel",{Name=rnd(),BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),
        Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(74,14),Font=Enum.Font.SourceSansSemibold,TextSize=11,
        TextXAlignment=Enum.TextXAlignment.Right,Text="",TextColor3=Color3.fromRGB(176,176,188),Parent=e.card})

    espStore[plr]=e; return e end
task.spawn(function() while not isDead() do
    local anyEsp=flags.espChams or flags.espNames or flags.espRoleTags
    if not anyEsp then
        if next(espStore) then for p in pairs(espStore) do clearEsp(p) end end
        task.wait(0.5)
        continue
    end
    if Mono._rnFlag~=flags.espNames or os.clock()-(Mono._rnAt or 0)>0.5 then
        Mono._rnFlag=flags.espNames
        Mono._rnAt=os.clock()
        Mono.setRobloxNames(flags.espNames)
    end
    local camP=Camera.CFrame.Position
    for _,plr in ipairs(Mono.plrs) do if plr~=LocalPlayer then
        local ch,_,tHRP=Mono.hasBody(plr)
        if anyEsp and ch then
            local e=ensureEsp(plr); local role=Mono.espRole(plr); local col=espColor(role)
            local wantCh=flags.espChams and true or false
            if e._ch~=wantCh then e._ch=wantCh; e.hl.Enabled=wantCh end
            if wantCh then
                if e.hl.Adornee~=ch then e.hl.Adornee=ch end
                local ft=flags.espFill and 0.6 or 1
                if e._hlCol~=col then e._hlCol=col; e.hl.OutlineColor=col; e.hl.FillColor=col end
                if e._hlFill~=ft then e._hlFill=ft; e.hl.FillTransparency=ft end
            end
            local dist=math.floor((tHRP.Position-camP).Magnitude)
            local inRange=(flags.espMaxDist<=0 or dist<=flags.espMaxDist)
            e.dist=dist
            e.inRange=inRange
            e.col=col
            if flags.espNames and inRange then
                e.bb.Enabled=true; e.bb.Adornee=ch:FindFirstChild("Head") or tHRP
                local nm=plr.Name
                if flags.espRoleTags then nm=tagOf(role).."  "..nm end
                if e._nm~=nm then
                    e._nm=nm
                    e.name.Text=nm
                    e._nw=nil
                end
                local rd=roundData(plr); local coins=rd and rd.Coins
                local sub=dist.." м"
                if coins then sub=coins.." мон.  ·  "..sub end
                if e._sub~=sub then e._sub=sub; e.sub.Text=sub end
                if e._col~=col then e._col=col; e.name.TextColor3=col; e.edge.Color=col end

                local near,far=18,220
                local t=math.clamp((dist-near)/(far-near),0,1)
                local dim=t*0.55
                if e._dim~=dim then
                    e._dim=dim
                    e.scale.Scale=1-(t*0.45)
                    e.card.BackgroundTransparency=0.2+dim*0.5
                    e.edge.Transparency=0.75+dim*0.2
                    e.name.TextTransparency=dim
                    e.sub.TextTransparency=math.min(1,dim*1.25)
                    e.avatar.ImageTransparency=dim
                end
                local wantAv=flags.espAvatar and true or false
                if e._av~=wantAv then
                    e._av=wantAv
                    e.avatar.Visible=wantAv
                    e.name.Position=UDim2.new(0,wantAv and 36 or 12,0.5,0)
                    e._nw=nil
                end
                if e._nw~=(nm..sub..tostring(wantAv)) then
                    e._nw=nm..sub..tostring(wantAv)
                    local okN,nz=pcall(function()
                        return Mono.TextService:GetTextSize(nm,e.name.TextSize,e.name.Font,Vector2.new(4000,40))
                    end)
                    local okS,sz2=pcall(function()
                        return Mono.TextService:GetTextSize(sub,e.sub.TextSize,e.sub.Font,Vector2.new(4000,40))
                    end)
                    local nw=okN and nz.X or (#nm*8)
                    local sw=okS and sz2.X or (#sub*6)
                    local left=wantAv and 36 or 12
                    local w=math.clamp(math.ceil(left+nw+14+sw+10),150,520)
                    e.name.Size=UDim2.fromOffset(math.ceil(nw)+2,15)
                    e.sub.Size=UDim2.fromOffset(math.ceil(sw)+2,14)
                    e.card.Size=UDim2.fromOffset(w,32)
                    e.bb.Size=UDim2.fromOffset(w,40)
                end
                if flags.espAvatar and e.avatar.Image=="" and os.clock()-(e._avAt or -99)>4 then
                    local uid=plr.UserId
                    e._avAt=os.clock()
                    task.spawn(function()
                        local ok,url=pcall(function()
                            return Players:GetUserThumbnailAsync(uid,
                                Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size48x48)
                        end)
                        if ok and url and e.avatar and e.avatar.Parent then e.avatar.Image=url end
                    end)
                end
            else e.bb.Enabled=false end
        else clearEsp(plr) end
    end end
    task.wait(0.05)
end end)

local boxStore={}
local function clearBox(plr)
    local b=boxStore[plr]
    if b then for _,l in ipairs(b) do Mono.dropDraw(l) end; boxStore[plr]=nil end
end
local function ensureBox(plr)
    local b=boxStore[plr]
    if b then return b end
    b={}
    for i=1,4 do
        b[i]=Mono.newLine(1)
    end
    boxStore[plr]=b; return b
end
local tracerStore={}
local function clearTracer(plr)
    local t=tracerStore[plr]
    if t then Mono.dropDraw(t); tracerStore[plr]=nil end
end
local function ensureTracer(plr)
    local t=tracerStore[plr]
    if t then return t end
    t=Mono.newLine(2)
    tracerStore[plr]=t; return t
end
local function tracerOrigin()
    local vp=Camera.ViewportSize
    local from=flags.espTracerFrom
    if from=="Top" then return Vector2.new(vp.X*0.5,0)
    elseif from=="Center" then return Vector2.new(vp.X*0.5,vp.Y*0.5)
    elseif from=="Bottom Left" then return Vector2.new(0,vp.Y)
    elseif from=="Bottom Right" then return Vector2.new(vp.X,vp.Y)
    elseif from=="Mouse" then
        local m=UserInputService:GetMouseLocation()
        return Vector2.new(m.X,m.Y)
    end
    return Vector2.new(vp.X*0.5,vp.Y)
end

local CORNERS={
    Vector3.new(-1,-1,-1),Vector3.new(-1,-1,1),Vector3.new(-1,1,-1),Vector3.new(-1,1,1),
    Vector3.new(1,-1,-1),Vector3.new(1,-1,1),Vector3.new(1,1,-1),Vector3.new(1,1,1),
}
Mono.boundsCache=setmetatable({},{__mode="k"})
Mono.bodyCache=setmetatable({},{__mode="k"})
function Mono.bodyParts(ch)
    local e=Mono.bodyCache[ch]
    if e then
        if not e.dirty then return e.list end
    else
        e={dirty=true,list={}}
        Mono.bodyCache[ch]=e
        local function soil() e.dirty=true end
        ch.ChildAdded:Connect(soil)
        ch.ChildRemoved:Connect(soil)
    end
    local l=e.list
    table.clear(l)
    for _,d in ipairs(ch:GetChildren()) do
        if d:IsA("BasePart") then l[#l+1]=d end
    end
    e.dirty=false
    return l
end
local function charBounds(ch)
    local hrp=getHRP(ch); if not hrp then return nil end
    local base=hrp.CFrame
    local minX,minY,minZ=math.huge,math.huge,math.huge
    local maxX,maxY,maxZ=-math.huge,-math.huge,-math.huge
    local found=false
    local body=Mono.bodyParts(ch)
    for i=1,#body do
        local d=body[i]
        if d.Parent then
            local rel=base:PointToObjectSpace(d.Position)
            local h=d.Size*0.5
            local r=math.max(h.X,h.Y,h.Z)
            if rel.X-h.X<minX then minX=rel.X-h.X end
            if rel.X+h.X>maxX then maxX=rel.X+h.X end
            if rel.Y-h.Y<minY then minY=rel.Y-h.Y end
            if rel.Y+h.Y>maxY then maxY=rel.Y+h.Y end
            if rel.Z-r<minZ then minZ=rel.Z-r end
            if rel.Z+r>maxZ then maxZ=rel.Z+r end
            found=true
        end
    end
    if not found then return base,Vector3.new(4,6,2) end
    local size=Vector3.new(maxX-minX,maxY-minY,maxZ-minZ)
    local off=Vector3.new((minX+maxX)*0.5,(minY+maxY)*0.5,(minZ+maxZ)*0.5)
    local prev=Mono.boundsCache[ch]
    if prev then
        local a=0.25
        size=prev.size:Lerp(size,a)
        off=prev.off:Lerp(off,a)
        prev.size,prev.off=size,off
    else
        Mono.boundsCache[ch]={size=size,off=off}
    end
    return base*CFrame.new(off),size
end
local box3Store={}
local function clearBox3(plr)
    local b=box3Store[plr]
    if b then for _,l in ipairs(b) do Mono.dropDraw(l) end; box3Store[plr]=nil end
end
local function ensureBox3(plr)
    local b=box3Store[plr]
    if b then return b end
    b={}
    for i=1,12 do b[i]=Mono.newLine(1) end
    box3Store[plr]=b; return b
end
local BOX3_EDGES={
    {1,2},{1,3},{1,5},{2,4},{2,6},{3,4},{3,7},{4,8},{5,6},{5,7},{6,8},{7,8},
}

local R15Bones={{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}}
local R6Bones={{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}
local skelStore={}
local function clearSkel(plr)
    local s=skelStore[plr]
    if not s then return end
    for _,l in ipairs(s.lines) do Mono.dropDraw(l) end
    skelStore[plr]=nil
end
local function ensureSkel(plr,ch)
    local bones=ch:FindFirstChild("UpperTorso") and R15Bones or R6Bones
    local s=skelStore[plr]
    if s and s.bones==bones and s.char==ch then return s end
    if s then clearSkel(plr) end
    s={bones=bones,lines={},char=ch,uniq={},pair={},vx={},vy={},vok={}}
    local idx={}
    for i=1,#bones do
        s.lines[i]=Mono.newLine(2)
        local ja,jb
        for k=1,2 do
            local p=ch:FindFirstChild(bones[i][k])
            local j
            if p then
                j=idx[p]
                if not j then s.uniq[#s.uniq+1]=p; j=#s.uniq; idx[p]=j end
            end
            if k==1 then ja=j else jb=j end
        end
        s.pair[i]={ja,jb}
    end
    skelStore[plr]=s; return s
end
bind(RunService.RenderStepped,function()
    local doBox,doSkel,doTracer,doBox3=flags.espBox,flags.espSkeleton,flags.espTracers,flags.espBox3D
    if not doBox and next(boxStore) then for p in pairs(boxStore) do clearBox(p) end end
    if not doSkel and next(skelStore) then for p in pairs(skelStore) do clearSkel(p) end end
    if not doTracer and next(tracerStore) then for p in pairs(tracerStore) do clearTracer(p) end end
    if not doBox3 and next(box3Store) then for p in pairs(box3Store) do clearBox3(p) end end
    if not (doBox or doSkel or doTracer or doBox3) then return end
    refreshGuiRects()
    local needCorners=doBox or doBox3
    local camCF=Camera.CFrame
    local camPos,camLook=camCF.Position,camCF.LookVector
    local tOrigin=doTracer and tracerOrigin() or nil
    for _,plr in ipairs(Mono.plrs) do if plr~=LocalPlayer then
        local ch,_,cullRoot=Mono.hasBody(plr)
        if ch then
            if cullRoot and (cullRoot.Position-camPos):Dot(camLook)<=0 then
                local hb=boxStore[plr]
                if hb then for i=1,#hb do hb[i].Visible=false end end
                local h3=box3Store[plr]
                if h3 then for i=1,#h3 do h3[i].Visible=false end end
                local ht=tracerStore[plr]
                if ht then ht.Visible=false end
                local hs=skelStore[plr]
                if hs then
                    for i=1,#hs.lines do local l=hs.lines[i]; if l then l.Visible=false end end
                end
                continue
            end
            local col=espColor(Mono.espRole(plr))

            local pts,okPts
            local bx1,by1,bx2,by2
            local allAhead=false
            if needCorners then
                local cf,size=charBounds(ch)
                if cf then
                    pts,okPts={},true
                    bx1,by1,bx2,by2=math.huge,math.huge,-math.huge,-math.huge
                    local half=size*0.5
                    local hx,hy,hz=half.X,half.Y,half.Z
                    local ahead=0
                    for i=1,8 do
                        local c=CORNERS[i]
                        local v=Camera:WorldToViewportPoint(
                            cf:PointToWorldSpace(Vector3.new(c.X*hx,c.Y*hy,c.Z*hz)))
                        pts[i]=Vector2.new(v.X,v.Y)
                        if v.Z>0 then
                            ahead=ahead+1
                            if v.X<bx1 then bx1=v.X end
                            if v.X>bx2 then bx2=v.X end
                            if v.Y<by1 then by1=v.Y end
                            if v.Y>by2 then by2=v.Y end
                        end
                    end
                    allAhead=(ahead==8)
                    if ahead<4 then okPts=false end
                    if okPts and ((bx2-bx1)<1 or (by2-by1)<1) then okPts=false end
                else okPts=false end
            end
            local blocked=okPts and rectBlocked(bx1,by1,bx2,by2) or false

            if doBox then
                local b=ensureBox(plr)
                if okPts and not blocked then
                    local tl,tr=Vector2.new(bx1,by1),Vector2.new(bx2,by1)
                    local bl,br=Vector2.new(bx1,by2),Vector2.new(bx2,by2)
                    local segs={{tl,tr},{tr,br},{br,bl},{bl,tl}}
                    for i=1,4 do
                        local seg,l=segs[i],b[i]
                        l.From,l.To,l.Color,l.Visible=seg[1],seg[2],col,true
                    end
                else
                    for _,l in ipairs(b) do l.Visible=false end
                end
            end
            if doBox3 then
                local b=ensureBox3(plr)
                if okPts and allAhead and not blocked then
                    for i=1,12 do
                        local e2=BOX3_EDGES[i]
                        local l=b[i]
                        l.From,l.To,l.Color,l.Visible=pts[e2[1]],pts[e2[2]],col,true
                    end
                else
                    for _,l in ipairs(b) do l.Visible=false end
                end
            end
            if doTracer then
                local t=ensureTracer(plr)
                local tx,ty
                local thrp=cullRoot
                local far=false
                if thrp and flags.espMaxDist>0 then
                    far=(thrp.Position-camPos).Magnitude>flags.espMaxDist
                end
                if not far then
                    if okPts then
                        tx,ty=(bx1+bx2)*0.5,by2
                    elseif thrp then
                        local v=Camera:WorldToViewportPoint(thrp.Position-Vector3.new(0,3,0))
                        if v.Z>0 then tx,ty=v.X,v.Y end
                    end
                end
                if tx and not pointBlocked(tx,ty) then
                    t.From=tOrigin; t.To=Vector2.new(tx,ty); t.Color=col; t.Visible=true
                else t.Visible=false end
            end
            if doSkel then
                local s=ensureSkel(plr,ch)
                local rootHrp=cullRoot
                local vis=false
                if rootHrp then
                    local rv=Camera:WorldToViewportPoint(rootHrp.Position)
                    local vp=Camera.ViewportSize
                    vis=rv.Z>0 and rv.X>-250 and rv.X<vp.X+250 and rv.Y>-250 and rv.Y<vp.Y+250
                end
                if not vis then
                    for i=1,#s.lines do local l=s.lines[i]; if l then l.Visible=false end end
                else
                    local uq,vx,vy,vok=s.uniq,s.vx,s.vy,s.vok
                    for j=1,#uq do
                        local p=uq[j]
                        if p.Parent then
                            local v=Camera:WorldToViewportPoint(p.Position)
                            vx[j],vy[j],vok[j]=v.X,v.Y,v.Z>0
                        else vok[j]=false end
                    end
                    for i=1,#s.bones do
                        local line=s.lines[i]
                        if line then
                            local pr=s.pair[i]
                            local ja,jb=pr[1],pr[2]
                            if ja and jb and vok[ja] and vok[jb]
                                and not pointBlocked(vx[ja],vy[ja]) and not pointBlocked(vx[jb],vy[jb]) then
                                line.From=Vector2.new(vx[ja],vy[ja]); line.To=Vector2.new(vx[jb],vy[jb])
                                line.Color=col; line.Visible=true
                            else line.Visible=false end
                        end
                    end
                end
            end
        else
            if doBox then clearBox(plr) end
            if doSkel then clearSkel(plr) end
            if doTracer then clearTracer(plr) end
            if doBox3 then clearBox3(plr) end
        end
    end end
end)
bind(Players.PlayerRemoving,function(plr) clearEsp(plr); clearSkel(plr); clearBox(plr); clearTracer(plr); clearBox3(plr) end)

local coinContainerRef
local function getCoinContainer()
    if coinContainerRef and coinContainerRef.Parent then return coinContainerRef end
    local map=CollectionService:GetTagged("CurrentMap")[1]
    coinContainerRef=(map and map:FindFirstChild("CoinContainer")) or workspace:FindFirstChild("CoinContainer",true)
    return coinContainerRef
end
local function coinTaken(d) local c=d:GetAttribute("Collected"); return c==true or c=="true" end
local function freshCoins()
    local out={}
    local tagged=CollectionService:GetTagged("ServerCoinPart")
    if #tagged>0 then
        for _,d in ipairs(tagged) do
            if d:IsA("BasePart") and d.Parent and not coinTaken(d) then out[#out+1]=d end
        end
        return out
    end
    local c=getCoinContainer()
    if c then for _,d in ipairs(c:GetChildren()) do if d:IsA("BasePart") and (d:GetAttribute("CoinID")~=nil or d.Name=="Coin_Server") and not coinTaken(d) then out[#out+1]=d end end end
    return out
end
local coinCache={}
task.spawn(function() while not isDead() do
    if flags.coinEsp or flags.autoCoins then
        coinCache=freshCoins(); task.wait(0.2)
    else
        if #coinCache>0 then coinCache={} end
        task.wait(1)
    end
end end)
local coinEspStore={}
task.spawn(function() while not isDead() do
    if flags.coinEsp then local seen={}
        for _,coin in ipairs(coinCache) do seen[coin]=true
            if not coinEspStore[coin] then
                local vis=coin:FindFirstChild("CoinVisual"); local ad=(vis and vis:FindFirstChild("MainCoin")) or vis or coin
                coinEspStore[coin]=create("Highlight",{Name=rnd(),Adornee=ad,FillColor=Color3.fromRGB(255,205,55),FillTransparency=0.25,OutlineColor=Color3.fromRGB(255,235,150),OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Parent=EspGui}) end end
        for coin,hl in pairs(coinEspStore) do if not seen[coin] or not coin.Parent then hl:Destroy();coinEspStore[coin]=nil end end
    elseif next(coinEspStore) then for coin,hl in pairs(coinEspStore) do hl:Destroy();coinEspStore[coin]=nil end end
    task.wait(0.15)
end end)

local GameplayR=RS:WaitForChild("Remotes"):WaitForChild("Gameplay")

for _,rn in ipairs({"TeleportToPart","RoundStart","RoundEndFade","LoadingMap","GameOver","VictoryScreen"}) do
    local r=GameplayR:FindFirstChild(rn)
    if r and r:IsA("RemoteEvent") then bind(r.OnClientEvent,Mono.markTeleport) end
end
bind(LocalPlayer.CharacterAdded,Mono.markTeleport)

local coinBagFull=false
local CoinCollectedR=GameplayR:FindFirstChild("CoinCollected")
local CoinsStartedR=GameplayR:FindFirstChild("CoinsStarted")
if CoinCollectedR then bind(CoinCollectedR.OnClientEvent,function(_,collected,capacity)
    if type(collected)=="number" and type(capacity)=="number" and capacity>0 and collected>=capacity then
        if not coinBagFull then
            coinBagFull=true
            if flags.autoCoins then notify("Сумка заполнена. Автосбор остановлен.",4) end
        end
    end
end) end
if CoinsStartedR then bind(CoinsStartedR.OnClientEvent,function() coinBagFull=false end) end

local farmBlack={}
task.spawn(function()
    local target,since,farming,prevWS
    local function standDown()
        if not farming then return end
        farming=false
        local ch2=LocalPlayer.Character
        local hum2=ch2 and ch2:FindFirstChildOfClass("Humanoid")
        if hum2 then pcall(function() hum2.PlatformStand=false; if prevWS then hum2.WalkSpeed=prevWS end end) end
        Mono.wantPS=false
        Mono.wantNoclip=false
        Mono.recollide(hum2)
        unstick(ch2)
        prevWS=nil
    end
    while not isDead() do
        if flags.autoCoins and not coinBagFull and alive(LocalPlayer) and not Mono.teleporting() then
            local ch=LocalPlayer.Character; local hrp=getHRP(ch); local hum=ch and ch:FindFirstChildOfClass("Humanoid")
            if hrp and hum then
                local coin,bd
                for _,c in ipairs(coinCache) do
                    if c.Parent and not coinTaken(c) and not (farmBlack[c] and os.clock()<farmBlack[c]) then
                        local d=(c.Position-hrp.Position).Magnitude
                        if d<=Mono.COIN_MAX_DIST and (not bd or d<bd) then bd,coin=d,c end
                    end
                end
                if coin then
                    if not farming then farming=true; prevWS=hum.WalkSpeed; pcall(function() hum.PlatformStand=true end); Mono.wantPS=true; Mono.wantNoclip=true end
                    local spd=COLLECT_SPEED
                    pcall(function() hum.WalkSpeed=spd end)
                    if coin~=target then target=coin; since=os.clock() end
                    if os.clock()-since>5 then farmBlack[coin]=os.clock()+8; target=nil; task.wait()
                    else
                        local dt=RunService.RenderStepped:Wait()
                        uncollide(ch)
                        local dir=coin.Position-hrp.Position
                        if dir.Magnitude>2 then hrp.CFrame=CFrame.new(hrp.Position+dir.Unit*math.min(dir.Magnitude,spd*dt)); hrp.AssemblyLinearVelocity=Vector3.zero end
                        if typeof(firetouchinterest)=="function" then pcall(function() firetouchinterest(hrp,coin,0);firetouchinterest(hrp,coin,1) end) end
                    end
                else
                    standDown()
                    target=nil; task.wait(0.25)
                end
            else task.wait(0.1) end
        else
            standDown()
            target=nil; task.wait(0.2)
        end
    end
end)

local function findDroppedGun()
    for _,p in ipairs(CollectionService:GetTagged("GunDrop")) do
        if p:IsA("BasePart") and p:IsDescendantOf(workspace) then return p end
    end
    local map=CollectionService:GetTagged("CurrentMap")[1]
    if map then
        local g=map:FindFirstChild("GunDrop")
        if g and g:IsA("BasePart") then return g end
    end
    for _,d in ipairs(workspace:GetChildren()) do
        if d:IsA("BasePart") and d.Name=="GunDrop" then return d end
        if d:IsA("Model") then
            local g=d:FindFirstChild("GunDrop")
            if g and g:IsA("BasePart") then return g end
        end
    end
end
local droppedGun
local gunEspHL,gunEspBB
task.spawn(function() while not isDead() do
    if not flags.gunEsp then
        if gunEspHL then gunEspHL.Enabled=false end
        if gunEspBB then gunEspBB.Enabled=false end
        task.wait(0.5)
        continue
    end
    local h=droppedGun
    if h and h.Parent then
        if not gunEspHL then gunEspHL=create("Highlight",{Name=rnd(),FillColor=Color3.fromRGB(90,150,255),FillTransparency=0.35,OutlineColor=Color3.fromRGB(170,210,255),OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Parent=EspGui}) end
        if not gunEspBB then
            gunEspBB=create("BillboardGui",{Name=rnd(),Size=UDim2.fromOffset(160,18),AlwaysOnTop=true,StudsOffsetWorldSpace=Vector3.new(0,2,0),Parent=EspGui},
                {create("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=Enum.Font.SourceSansBold,TextSize=12,TextColor3=Color3.fromRGB(140,190,255),TextStrokeTransparency=.4,Text="ПИСТОЛЕТ"})})
        end
        gunEspHL.Adornee=h; gunEspHL.Enabled=true
        gunEspBB.Adornee=h; gunEspBB.Enabled=flags.gunEspDist
        if flags.gunEspDist then
            local hrp=getHRP(LocalPlayer.Character)
            local dist=hrp and math.floor((h.Position-hrp.Position).Magnitude) or 0
            local lbl=gunEspBB:FindFirstChildOfClass("TextLabel"); if lbl then lbl.Text="ПИСТОЛЕТ  ·  "..dist.." м" end
        end
    else
        if gunEspHL then gunEspHL.Enabled=false end
        if gunEspBB then gunEspBB.Enabled=false end
    end
    task.wait(0.1)
end end)
local grabbing=false
local function touchGun(h)
    local hrp=getHRP(LocalPlayer.Character)
    if not (hrp and h and h.Parent) then return false end
    if typeof(firetouchinterest)=="function" then
        pcall(function()
            for _=1,4 do
                firetouchinterest(hrp,h,0)
                firetouchinterest(hrp,h,1)
            end
        end)
    end
    return findWeapon("Gun")~=nil
end
function Mono.canAct()
    if Mono.teleporting() then return false end
    local ch=LocalPlayer.Character
    if not ch or not ch.Parent then return false end
    local hum=ch:FindFirstChildOfClass("Humanoid")
    if not (hum and hum.Health>0) then return false end
    if not getHRP(ch) then return false end
    if LocalPlayer:GetAttribute("Alive")==false then return false end
    local d=roundData(LocalPlayer)
    if d and d.Dead==true then return false end
    return true
end
local function grabGunOnce(target)
    if grabbing then return false end
    local h=target or droppedGun or findDroppedGun()
    local hrp=getHRP(LocalPlayer.Character)
    if not (h and h.Parent and hrp and Mono.canAct()) then return false end
    grabbing=true
    if touchGun(h) then
        notify("Пистолет шерифа подобран")
        grabbing=false
        return true
    end
    local back=hrp.CFrame
    for _=1,10 do
        local myhrp=getHRP(LocalPlayer.Character)
        if not (myhrp and h.Parent) then break end
        if not Mono.canAct() then break end
        Mono.markSelfTP()
        myhrp.CFrame=CFrame.new(h.Position); myhrp.AssemblyLinearVelocity=Vector3.zero
        if touchGun(h) then break end
        RunService.Heartbeat:Wait()
    end
    local myhrp=getHRP(LocalPlayer.Character)
    if myhrp then myhrp.CFrame=back; myhrp.AssemblyLinearVelocity=Vector3.zero end
    local got=findWeapon("Gun")~=nil
    if got then notify("Пистолет шерифа подобран") end
    grabbing=false
    return got
end
local function onGunAppeared(inst)
    if not (inst and inst:IsA("BasePart") and inst:IsDescendantOf(workspace)) then return end
    droppedGun=inst
    if flags.autoGun and not grabbing and myRole()~="Murderer" and not findWeapon("Gun") and Mono.canAct() then
        task.spawn(grabGunOnce,inst)
    end
end
pcall(function()
    bind(CollectionService:GetInstanceAddedSignal("GunDrop"),onGunAppeared)
    bind(CollectionService:GetInstanceRemovedSignal("GunDrop"),function(i)
        if droppedGun==i then droppedGun=nil end
    end)
end)
bind(workspace.DescendantAdded,function(d)
    if d.Name=="GunDrop" then task.defer(onGunAppeared,d) end
end)
task.spawn(function() while not isDead() do
    if flags.gunEsp or flags.autoGun then
        local g=findDroppedGun()
        droppedGun=g
        if g and flags.autoGun and not grabbing and myRole()~="Murderer" and not findWeapon("Gun") and Mono.canAct() then
            grabGunOnce(g)
        end
    elseif droppedGun then droppedGun=nil end
    task.wait((flags.gunEsp or flags.autoGun) and 0.1 or 0.6)
end end)

Mono.lightStore=nil
Mono.shadowOrig=nil
function Mono.shadowsOff()
    if Mono.shadowOrig==nil then Mono.shadowOrig=Lighting.GlobalShadows end
    pcall(function() Lighting.GlobalShadows=false end)
end
function Mono.shadowsRestore()
    if flags.fullbright or flags.fpsBoost then return end
    if Mono.shadowOrig~=nil then
        pcall(function() Lighting.GlobalShadows=Mono.shadowOrig end)
        Mono.shadowOrig=nil
    end
end
function Mono.brightApply()
    if not Mono.lightStore then
        Mono.lightStore={Lighting.Brightness,Lighting.ClockTime,Lighting.Ambient,
            Lighting.OutdoorAmbient,Lighting.FogEnd,Lighting.FogStart,Lighting.ExposureCompensation}
    end
    pcall(function()
        Lighting.Brightness=math.max(Lighting.Brightness,3)
        Lighting.ClockTime=14
        Lighting.Ambient=Color3.new(1,1,1)
        Lighting.OutdoorAmbient=Color3.new(1,1,1)
        Lighting.FogStart=1e6
        Lighting.FogEnd=1e6
        Lighting.ExposureCompensation=0
    end)
    Mono.shadowsOff()
end
function Mono.brightRestore()
    local s=Mono.lightStore
    if s then
        pcall(function()
            Lighting.Brightness,Lighting.ClockTime,Lighting.Ambient=s[1],s[2],s[3]
            Lighting.OutdoorAmbient,Lighting.FogEnd,Lighting.FogStart,Lighting.ExposureCompensation=s[4],s[5],s[6],s[7]
        end)
        Mono.lightStore=nil
    end
    Mono.shadowsRestore()
end
function Mono.gfxApply()
    local atm=Lighting:FindFirstChildOfClass("Atmosphere")
    if atm and not Mono.atmStore then
        Mono.atmStore={atm,atm.Density,atm.Haze,atm.Glare}
        pcall(function() atm.Density=0; atm.Haze=0; atm.Glare=0 end)
    end
    Mono.shadowsOff()
end
function Mono.gfxRestore()
    local a=Mono.atmStore
    if a then
        pcall(function() if a[1].Parent then a[1].Density=a[2]; a[1].Haze=a[3]; a[1].Glare=a[4] end end)
        Mono.atmStore=nil
    end
    Mono.shadowsRestore()
end
local function setFullbright(on)
    if on then Mono.brightApply() else Mono.brightRestore() end
end
local fpsStore,fpsConn
local function fxKill(e,store)
    if store[e]~=nil then return end
    if e:IsA("PostEffect") then if e.Enabled then e.Enabled=false; store[e]={"en"} end
    elseif e:IsA("ParticleEmitter") or e:IsA("Trail") or e:IsA("Smoke") or e:IsA("Fire") or e:IsA("Sparkles") or e:IsA("Beam") then if e.Enabled then e.Enabled=false; store[e]={"en"} end
    elseif e:IsA("Decal") or e:IsA("Texture") then store[e]={"tr",e.Transparency}; e.Transparency=1
    elseif e:IsA("SurfaceAppearance") then store[e]={"par",e.Parent}; e.Parent=nil
    elseif e:IsA("BasePart") then
        local mat,refl=e.Material,e.Reflectance
        local tex=e:IsA("MeshPart") and e.TextureID or nil
        if mat~=Enum.Material.SmoothPlastic or refl~=0 or (tex and tex~="") then
            store[e]={"part",mat,refl,tex}
            pcall(function()
                e.Material=Enum.Material.SmoothPlastic
                e.Reflectance=0
                if tex and tex~="" then e.TextureID="" end
            end)
        end
    end
end
local function setFPSBoost(on)
    if on then
        fpsStore={changed=Mono.fxPending or {}}
        Mono.fxPending=nil
        Mono.gfxApply()
        local terrain=workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            local okD,d=pcall(function() return terrain.Decoration end)
            if okD then fpsStore.decor=d; pcall(function() terrain.Decoration=false end) end
            fpsStore.water={terrain.WaterWaveSize,terrain.WaterWaveSpeed,terrain.WaterReflectance}
            terrain.WaterWaveSize=0;terrain.WaterWaveSpeed=0;terrain.WaterReflectance=0
        end
        fpsConn=workspace.DescendantAdded:Connect(function(e) if flags.fpsBoost and fpsStore then task.defer(fxKill,e,fpsStore.changed) end end)
        task.spawn(function() local s=fpsStore.changed; local n=0
            for _,e in ipairs(Lighting:GetDescendants()) do fxKill(e,s) end
            for _,e in ipairs(workspace:GetDescendants()) do
                if not (flags.fpsBoost and fpsStore and fpsStore.changed==s) then return end
                fxKill(e,s); n+=1; if n%900==0 then RunService.Heartbeat:Wait() end
            end
        end)
    elseif fpsStore then
        local s=fpsStore.changed
        Mono.fxPending=s
        Mono.gfxRestore()
        local terrain=workspace:FindFirstChildOfClass("Terrain")
        if terrain and fpsStore.water then terrain.WaterWaveSize,terrain.WaterWaveSpeed,terrain.WaterReflectance=fpsStore.water[1],fpsStore.water[2],fpsStore.water[3] end
        if terrain and fpsStore.decor~=nil then pcall(function() terrain.Decoration=fpsStore.decor end) end
        if fpsConn then fpsConn:Disconnect();fpsConn=nil end; fpsStore=nil
        task.spawn(function() local n=0 for e,info in pairs(s) do
            if Mono.fxPending~=s then return end
            pcall(function()
            if info[1]=="en" then e.Enabled=true
            elseif info[1]=="tr" then e.Transparency=info[2]
            elseif info[1]=="par" then e.Parent=info[2]
            elseif info[1]=="part" then
                e.Material=info[2]; e.Reflectance=info[3]
                if info[4] and info[4]~="" then e.TextureID=info[4] end
            end end)
            s[e]=nil
            n+=1; if n%900==0 then RunService.Heartbeat:Wait() end end
            if Mono.fxPending==s then Mono.fxPending=nil end end)
    end
end
unstick=function(ch)
    if not ch then return end
    local hrp=getHRP(ch); if not hrp then return end
    task.spawn(function()
        local params=RaycastParams.new()
        params.FilterType=Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances={ch}
        local from=hrp.Position+Vector3.new(0,6,0)
        local hit=workspace:Raycast(from,Vector3.new(0,-200,0),params)
        Mono.markSelfTP()
        if hit then
            hrp.CFrame=CFrame.new(hit.Position+Vector3.new(0,3.5,0))
        else
            hrp.CFrame=hrp.CFrame+Vector3.new(0,4,0)
        end
        hrp.AssemblyLinearVelocity=Vector3.zero
        RunService.Heartbeat:Wait()
        for p in pairs(Mono.unclip) do
            if p.Parent and p.Name~="HumanoidRootPart" then p.CanCollide=true end
        end
        table.clear(Mono.unclip)
    end)
end
local function tpTo(pos)
    local hrp=getHRP(LocalPlayer.Character); if not hrp then return false end
    Mono.markSelfTP()
    hrp.CFrame=CFrame.new(pos+Vector3.new(0,3,0))
    return true
end

local function resolvePlayer(v)
    if typeof(v)=="Instance" and v:IsA("Player") then return v end
    if type(v)=="table" then
        for k,on in pairs(v) do
            local cand=(on==true) and k or on
            if typeof(cand)=="Instance" and cand:IsA("Player") then return cand end
            if type(cand)=="string" then local p=resolvePlayer(cand); if p then return p end end
        end
        return nil
    end
    if type(v)=="string" and #v>0 then
        local p=Players:FindFirstChild(v); if p and p:IsA("Player") then return p end
        local lv=v:lower()
        for _,q in ipairs(Mono.plrs) do
            if q.Name:lower()==lv or (q.DisplayName or ""):lower()==lv then return q end
        end
    end
    return nil
end

Mono.canClaim=(typeof(sethiddenproperty)=="function")
if not Mono.canClaim then
    Fallback.note("Отбрасывание","Только скорость",
        "Функция sethiddenproperty недоступна. Эффективность может быть ниже",
        {"Отбросить игрока","Отбросить всех","Отбросить убийцу","Отбросить шерифа"})
end
Mono.flungAt=setmetatable({},{__mode="k"})
Mono.FLING_MAX_DY=140
Mono.FLING_MAX_RISE=320
function Mono.voidY()
    local ok,v=pcall(function() return workspace.FallenPartsDestroyHeight end)
    return (ok and type(v)=="number") and v or -500
end
function Mono.alreadyFlung(p)
    local hrp=p and p.Character and getHRP(p.Character)
    if not hrp then return true end
    if os.clock()-(Mono.flungAt[p] or -60)<4 then return true end
    if hrp.AssemblyLinearVelocity.Magnitude>100 then return true end
    if hrp.Position.Y<Mono.voidY()+150 then return true end
    local mine=getHRP(LocalPlayer.Character)
    if mine then
        local dy=hrp.Position.Y-mine.Position.Y
        if dy<-60 or dy>120 then return true end
    end
    return false
end

local function flingPlayer(p,keepPos)
    if flinging then return false,"Уже выполняется отбрасывание" end
    local myCh=LocalPlayer.Character; local myHrp=getHRP(myCh)
    local hum=myCh and myCh:FindFirstChildOfClass("Humanoid")
    local tHrp=p and p.Character and getHRP(p.Character)
    if not (myHrp and hum and tHrp) then return false,"Персонаж временно недоступен" end
    local back=keepPos or myHrp.CFrame
    if Mono.teleporting() then return false,"Раунд только начался. Повторите через секунду." end
    if math.abs(tHrp.Position.Y-back.Position.Y)>Mono.FLING_MAX_DY then return false,"Слишком большой перепад высоты" end
    if tHrp.AssemblyLinearVelocity.Magnitude>340 then return false,"Игрок в воздухе. Дождитесь приземления." end

    Mono.flingAt=os.clock()
    flinging=true
    local moved=false
    local movel=0.1
    local t0=os.clock()
    local claimed
    while os.clock()-t0<flags.flingSeconds do
        if Mono.teleporting() then break end
        RunService.Heartbeat:Wait()
        local h=getHRP(LocalPlayer.Character)
        local t=p.Character and getHRP(p.Character)
        if not (h and t and h.Parent and t.Parent) then break end
        local tp=t.Position
        if tp.Y<Mono.voidY()+400 then break end
        if t.AssemblyLinearVelocity.Magnitude>340 then break end
        if tp.Y>back.Position.Y+Mono.FLING_MAX_RISE then break end
        if tp.Y<back.Position.Y-Mono.FLING_MAX_DY then break end
        h.CFrame=t.CFrame
        moved=true
        Mono.flungAt[p]=os.clock()
        if Mono.canClaim then
            pcall(function() sethiddenproperty(h,"PhysicsRepRootPart",t) end)
            claimed=h
        end
        local vel=h.AssemblyLinearVelocity
        h.AssemblyLinearVelocity=vel*flags.flingPower+Vector3.new(0,flags.flingPower,0)
        RunService.RenderStepped:Wait()
        if not h.Parent then break end
        h.AssemblyLinearVelocity=vel
        RunService.Stepped:Wait()
        if not h.Parent then break end
        h.AssemblyLinearVelocity=vel+Vector3.new(0,movel,0)
        movel=-movel
    end

    local function release(part)
        if part and Mono.canClaim then pcall(function() sethiddenproperty(part,"PhysicsRepRootPart",nil) end) end
    end
    release(claimed)
    local nowHrp=getHRP(LocalPlayer.Character)
    if nowHrp and nowHrp~=claimed then release(nowHrp) end

    if not moved then
        flinging=false
        Mono.recollide(LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"),true)
        return false,"Не удалось отбросить игрока. Повторите попытку."
    end

    local home=CFrame.new(back.Position+Vector3.new(0,4,0))
    for _=1,6 do
        local ch2=LocalPlayer.Character
        if not ch2 then break end
        for _,pp in ipairs(getCharParts(ch2)) do
            if pp.Parent then
                pp.AssemblyLinearVelocity=Vector3.zero
                pp.AssemblyAngularVelocity=Vector3.zero
            end
        end
        RunService.Heartbeat:Wait()
    end
    local h2=getHRP(LocalPlayer.Character)
    if h2 then
        h2.CFrame=home
        h2.AssemblyLinearVelocity=Vector3.zero
        h2.AssemblyAngularVelocity=Vector3.zero
    end
    flinging=false
    local hum2=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    Mono.recollide(hum2,true)
    local watch=os.clock()
    while os.clock()-watch<1.5 do
        RunService.Heartbeat:Wait()
        if Mono.teleporting() then break end
        local h3=getHRP(LocalPlayer.Character)
        if not h3 then break end
        local lv=h3.AssemblyLinearVelocity
        local av=h3.AssemblyAngularVelocity
        if badVec(lv) or badVec(av) or lv.Magnitude>200 or av.Magnitude>25 then
            h3.AssemblyLinearVelocity=Vector3.zero
            h3.AssemblyAngularVelocity=Vector3.zero
            h3.CFrame=home
        end
    end
    Mono.recollide(LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"),true)
    return true
end
local function flingAll()
    local myHrp=getHRP(LocalPlayer.Character)
    if not myHrp then notify("Ваш персонаж ещё не появился"); return end
    local home=myHrp.CFrame
    task.spawn(function()
        local n=0
        for _,p in ipairs(Mono.plrs) do
            if p~=LocalPlayer and Mono.hasBody(p) then
                if flingPlayer(p,home) then n=n+1 end
                task.wait(0.1)
            end
        end
        local h=getHRP(LocalPlayer.Character)
        if h then h.CFrame=home; h.AssemblyLinearVelocity=Vector3.zero end
        notify("Отброшено игроков — "..n)
    end)
end
task.spawn(function() while not isDead() do
    if (flags.autoFlingMurderer or flags.autoFlingSheriff)
        and Mono.hasBody(LocalPlayer) and not flinging and not Mono.teleporting() then
        local want
        for _,p in ipairs(Mono.plrs) do
            if p~=LocalPlayer and alive(p) and p.Character and getHRP(p.Character) then
                local r=roleOf(p)
                if ((flags.autoFlingMurderer and r=="Murderer")
                    or (flags.autoFlingSheriff and isGunRole(r)))
                    and not Mono.alreadyFlung(p) then
                    want=p; break
                end
            end
        end
        if want then flingPlayer(want) end
    end
    task.wait(0.5)
end end)

local MURD_ALERT_RANGE=50
local murdNotif=nil
local murdInRange=false
local function closeMurdNotif()
    murdInRange=false
    if murdNotif then
        pcall(function() murdNotif:Close() end)
        murdNotif=nil
    end
end
bind(RunService.Heartbeat,function()
    if not flags.murdererNotify then closeMurdNotif() return end
    local hrp=getHRP(LocalPlayer.Character)
    local m=findMurderer()
    local mh=(m and m~=LocalPlayer and alive(m)) and getHRP(m.Character) or nil
    if not (hrp and mh) then closeMurdNotif() return end
    local d=math.floor((mh.Position-hrp.Position).Magnitude)
    if d>MURD_ALERT_RANGE then
        if murdInRange then closeMurdNotif() end
        return
    end
    if not murdInRange then
        murdInRange=true
        murdNotif=Window:Notify({
            Title="Убийца рядом",
            Content=(m.DisplayName or m.Name).."  ·  "..d.." м",
            Icon="triangle-alert",
            Duration=4,
        })
    end
end)

local GiveWeaponR=GameplayR:FindFirstChild("GiveWeapon")
if GiveWeaponR then bind(GiveWeaponR.OnClientEvent,function(w) if w=="Knife" or w=="Gun" then notify("Ваша роль — "..(w=="Knife" and "убийца" or "шериф").."!",3) end end) end

do
    local eventsRU = { Knife = "Удар ножом", Gun = "Выстрел", Shot = "Выстрел", Throw = "Бросок ножа",
        Thrown = "Бросок ножа", ThrowingKnife = "Бросок ножа", KnifeThrown = "Бросок ножа",
        Melee = "Удар вблизи", Stab = "Удар ножом", Stabbed = "Удар ножом", Fall = "Падение",
        Death = "Гибель", Died = "Гибель", Reset = "Сброс персонажа", Trap = "Ловушка",
        Killed = "Выбывание", Eliminated = "Выбывание" }
    local function feedNotify(name,killType,role,color)
        local tag = role and (" ["..(role=="Murderer" and "У" or isGunRole(role) and "Ш" or "М").."]") or ""
        Window:Notify({Title="Лента выбываний",Content=tostring(name)..tag.."  ·  "..(eventsRU[killType] or "Выбывание"),Duration=4,Color=color})
    end
    local recentKillEvent={}
    local KillEventR=GameplayR:FindFirstChild("KillEvent")
    if KillEventR then bind(KillEventR.OnClientEvent,function(victim,roleColor,_,killType)
        if not victim then return end
        local nm=tostring(victim)
        recentKillEvent[nm]=os.clock()
        if flags.killFeed then
            local p=Players:FindFirstChild(nm)
            feedNotify(nm,killType,p and roleOf(p) or nil,
                typeof(roleColor)=="Color3" and roleColor or nil)
        end
    end) end
    local lastDead={}
    local function scanDeaths()
        if not (CRC and CRC.PlayerData) then return end
        for name,d in pairs(CRC.PlayerData) do
            local dead = (d.Dead==true)
            local was = lastDead[name]
            if was==false and dead then
                local seen=recentKillEvent[name]
                if flags.killFeed and not (seen and os.clock()-seen<2) then
                    feedNotify(name,nil,d.Role)
                end
            end
            lastDead[name]=dead
        end
    end
    local function watchDeaths(plr)
        if plr==LocalPlayer then return end
        local function hookChar(ch)
            local hum=ch and ch:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            local c
            c=hum.Died:Connect(function()
                local nm=plr.Name
                local seen=recentKillEvent[nm]
                if flags.killFeed and not (seen and os.clock()-seen<2) then
                    recentKillEvent[nm]=os.clock()
                    feedNotify(plr.DisplayName or nm,nil,roleOf(plr))
                end
            end)
            table.insert(conns,c)
        end
        if plr.Character then hookChar(plr.Character) end
        table.insert(conns,plr.CharacterAdded:Connect(function(ch)
            task.defer(function() hookChar(ch) end)
        end))
    end
    for _,p in ipairs(Mono.plrs) do watchDeaths(p) end
    bind(Players.PlayerAdded,watchDeaths)
    local PlayerDataChangedR=GameplayR:FindFirstChild("PlayerDataChanged")
    if PlayerDataChangedR then bind(PlayerDataChangedR.OnClientEvent,function() task.defer(scanDeaths) end) end
    local RoundStartR=GameplayR:FindFirstChild("RoundStart")
    if RoundStartR then bind(RoundStartR.OnClientEvent,function()
        lastDead={}; recentKillEvent={}; coinBagFull=false
        task.defer(scanDeaths)
    end) end
    task.spawn(function() while not isDead() do
        if flags.killFeed then scanDeaths(); task.wait(0.2) else task.wait(0.75) end
    end end)
end

bind(TeleportService.TeleportInitFailed,function(_,_,_,_)
    local p=hopFallbackPlace
    if not p then return end
    hopFallbackPlace=nil
    notify("Сервер заполнен. Roblox подбирает другой…")
    pcall(function() TeleportService:Teleport(p,LocalPlayer) end)
end)
Mono.afkFires=0
bind(LocalPlayer.Idled,function()
    if not flags.antiAfk then return end
    if not VirtualUser then pcall(function() VirtualUser=game:GetService("VirtualUser") end) end
    if not VirtualUser then return end
    local ch=LocalPlayer.Character
    local armed=false
    if ch then
        for _,t in ipairs(ch:GetChildren()) do
            if t:IsA("Tool") then armed=true break end
        end
    end
    local ok=pcall(function()
        VirtualUser:CaptureController()
        if armed then
            VirtualUser:MoveMouse(Vector2.new(0,0))
            VirtualUser:MoveMouse(Vector2.new(2,2))
        else
            VirtualUser:ClickButton2(Vector2.new())
        end
    end)
    if not ok then return end
    Mono.afkFires=Mono.afkFires+1
    if Mono.afkFires==1 then notify("Защита от отключения за бездействие сработала",4) end
end)

do
    local TrapSystem=RS:FindFirstChild("TrapSystem")
    local trapHls={}
    local function dropTrap(part)
        local h=trapHls[part]
        if h then pcall(function() h.hl:Destroy() end); pcall(function() h.bb:Destroy() end); trapHls[part]=nil end
    end
    local function addTrap(part)
        if trapHls[part] or not part:IsA("BasePart") then return end
        local hl=create("Highlight",{Name=rnd(),Adornee=part,FillColor=Color3.fromRGB(255,90,255),
            FillTransparency=0.4,OutlineColor=Color3.fromRGB(255,170,255),OutlineTransparency=0,
            DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Enabled=false,Parent=EspGui})
        local bb=create("BillboardGui",{Name=rnd(),Size=UDim2.fromOffset(90,16),AlwaysOnTop=true,
            StudsOffsetWorldSpace=Vector3.new(0,2,0),Adornee=part,Enabled=false,Parent=EspGui},
            {create("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=Enum.Font.SourceSansBold,
                TextSize=12,TextColor3=Color3.fromRGB(255,150,255),TextStrokeTransparency=.4,Text="ЛОВУШКА"})})
        trapHls[part]={hl=hl,bb=bb}
    end
    for _,d in ipairs(workspace:GetDescendants()) do
        if d.Name=="TrapVisual" then addTrap(d) end
    end
    bind(workspace.DescendantAdded,function(d)
        if d.Name=="TrapVisual" then task.defer(addTrap,d) end
    end)
    bind(workspace.DescendantRemoving,function(d)
        if trapHls[d] then dropTrap(d) end
    end)
    task.spawn(function() while not isDead() do
        for part,h in pairs(trapHls) do
            if not part.Parent then dropTrap(part)
            else
                h.hl.Enabled=flags.trapEsp
                h.bb.Enabled=flags.trapEsp
            end
        end
        task.wait(0.1)
    end end)

    if TrapSystem then
        local thl=TrapSystem:FindFirstChild("TrapHitLocal")
        if thl then
            bind(thl.OnClientEvent,function()
                if not flags.antiTrap then return end
                task.spawn(function()
                    local ch=LocalPlayer.Character
                    local hum=ch and ch:FindFirstChildOfClass("Humanoid")
                    if not hum then return end
                    local want=16
                    pcall(function() want=tonumber(UI.walkSpeed) or 16 end)
                    local t0=os.clock()
                    while os.clock()-t0<4.6 do
                        if hum.Parent then
                            if hum.WalkSpeed<want then hum.WalkSpeed=want end
                            if hum.JumpPower<40 then hum.UseJumpPower=true; hum.JumpPower=50 end
                        end
                        RunService.Heartbeat:Wait()
                    end
                end)
            end)
        end
    end
end
do
    local MAX_LINEAR=200
    local MAX_ANGULAR=20
    local ANCHOR_MIN=35
    local lastGood=nil
    local lastGoodAt=0
    local otherParts={}
    local flipped=setmetatable({},{__mode="k"})
    local nParts=0
    local function addPart(d)
        if d:IsA("BasePart") then
            nParts=nParts+1
            otherParts[nParts]=d
            if flags.antiFling and d.CanCollide then d.CanCollide=false; flipped[d]=true end
        end
    end
    local function restoreOthers()
        for d in pairs(flipped) do
            if d and d.Parent and d:IsA("BasePart") then d.CanCollide=true end
        end
        table.clear(flipped)
    end
    Mono.antiFlingRestore=restoreOthers
    local function hookChar(ch)
        if not ch then return end
        for _,d in ipairs(ch:GetDescendants()) do addPart(d) end
        bind(ch.DescendantAdded,function(d)
            if flags.antiFling then task.defer(addPart,d) end
        end)
    end
    local function rebuildOthers()
        table.clear(otherParts)
        nParts=0
        for _,p in ipairs(Mono.plrs) do
            if p~=LocalPlayer and p.Character then
                for _,d in ipairs(p.Character:GetDescendants()) do addPart(d) end
            end
        end
    end
    local function watch(p)
        if p==LocalPlayer then return end
        hookChar(p.Character)
        bind(p.CharacterAdded,function(ch) task.defer(function() hookChar(ch); rebuildOthers() end) end)
    end
    for _,p in ipairs(Mono.plrs) do watch(p) end
    bind(Players.PlayerAdded,function(p) watch(p); task.defer(rebuildOthers) end)
    bind(Players.PlayerRemoving,function() task.defer(rebuildOthers) end)
    task.spawn(function() while not isDead() do
        if flags.antiFling then rebuildOthers() end
        task.wait(3)
    end end)

    local function selfBusy()
        return flinging or flags.fly
    end
    local function guard()
        if not flags.antiFling or selfBusy() then return end
        local ch=LocalPlayer.Character
        local hrp=getHRP(ch)
        if not hrp then lastGood=nil return end

        if badCF(hrp.CFrame) then
            if lastGood then pcall(function() hrp.CFrame=lastGood end) end
            hrp.AssemblyLinearVelocity=Vector3.zero
            hrp.AssemblyAngularVelocity=Vector3.zero
            return
        end

        local lv=hrp.AssemblyLinearVelocity
        if badVec(lv) then hrp.AssemblyLinearVelocity=Vector3.zero
        elseif lv.Magnitude>MAX_LINEAR then hrp.AssemblyLinearVelocity=lv.Unit*MAX_LINEAR end
        local av=hrp.AssemblyAngularVelocity
        if badVec(av) or av.Magnitude>MAX_ANGULAR then hrp.AssemblyAngularVelocity=Vector3.zero end

        local hum0=ch:FindFirstChildOfClass("Humanoid")
        local maxRise=60
        if hum0 and hum0.UseJumpPower then maxRise=math.max(60,hum0.JumpPower*1.4) end
        local lv2=hrp.AssemblyLinearVelocity
        if (not flags.infJump) and lv2.Y>maxRise then
            hrp.AssemblyLinearVelocity=Vector3.new(lv2.X,maxRise,lv2.Z)
        end

        local cp=getCharParts(ch)
        for i=1,#cp do
            local p=cp[i]
            if p.Parent then
                if badVec(p.AssemblyLinearVelocity) then p.AssemblyLinearVelocity=Vector3.zero end
                local pav=p.AssemblyAngularVelocity
                if badVec(pav) or pav.Magnitude>MAX_ANGULAR then p.AssemblyAngularVelocity=Vector3.zero end
                if badCF(p.CFrame) and lastGood then pcall(function() p.CFrame=lastGood end) end
            end
        end

        if not Mono.wantPS then
            if hum0 and hum0.PlatformStand then hum0.PlatformStand=false end
        end

        local now=os.clock()
        local exempt = Mono.teleporting() or Mono.selfTeleporting() or flags.autoCoins
        if lastGood and not exempt then
            local dt=math.clamp(now-lastGoodAt,1/240,0.5)
            local allow=math.max(ANCHOR_MIN,(MAX_LINEAR+100)*dt)
            if (hrp.Position-lastGood.Position).Magnitude>allow then
                pcall(function() hrp.CFrame=lastGood end)
                hrp.AssemblyLinearVelocity=Vector3.zero
                hrp.AssemblyAngularVelocity=Vector3.zero
                return
            end
        end
        lastGood=hrp.CFrame
        lastGoodAt=now
    end
    local function sweepCollide()
        if not flags.antiFling or flinging then return end
        for i=1,nParts do
            local d=otherParts[i]
            if d and d.Parent and d.CanCollide then d.CanCollide=false; flipped[d]=true end
        end
    end
    bind(RunService.Heartbeat,sweepCollide)
    bind(RunService.Stepped,guard)
    bind(RunService.Heartbeat,guard)
    bind(RunService.RenderStepped,guard)

    local MOVERS={"BodyVelocity","BodyAngularVelocity","BodyThrust","BodyForce","BodyPosition","BodyGyro",
        "LinearVelocity","AngularVelocity","VectorForce","Torque","AlignPosition","AlignOrientation",
        "RocketPropulsion"}
    local function isMover(d)
        for _,c in ipairs(MOVERS) do if d:IsA(c) then return true end end
        return false
    end
    local function killMover(d)
        if d==flyBV or d==flyBG or flags.fly or flinging then return end
        if d.Parent then pcall(function() d:Destroy() end) end
    end
    local function watchSelf(ch)
        if not ch then return end
        bind(ch.DescendantAdded,function(d)
            if not flags.antiFling or flags.fly then return end
            if not isMover(d) then return end
            task.defer(killMover,d)
        end)
    end
    task.spawn(function() while not isDead() do
        if flags.antiFling and not flags.fly and not flinging then
            local ch=LocalPlayer.Character
            if ch then
                for _,d in ipairs(ch:GetDescendants()) do
                    if isMover(d) then killMover(d) end
                end
            end
        end
        task.wait(0.5)
    end end)
    watchSelf(LocalPlayer.Character)
    bind(LocalPlayer.CharacterAdded,watchSelf)
end

if ChileAccess.closed then return end
local Menu = MonoUI.new({
    Title = "CHILE PROJECT", Version = "MM2", Width = 884, Height = 568,
})
Window = Menu

Menu:Tab("Modules"); Menu:Tab("Players"); Menu:Tab("Server"); Menu:Tab("Configs"); Menu:Tab("Settings")

Menu:Category("Favorites", "star")
local Combat    = Menu:Category("Combat",    "crosshair")
local PlayerCat = Menu:Category("Player",    "user")
local Visuals   = Menu:Category("Visuals",   "eye")
local Teleport  = Menu:Category("Teleport",  "map-pin")
local Safety    = Menu:Category("Safety",    "shield")
local Utility   = Menu:Category("Utility",   "wrench")

Combat:Section("Murderer + Sheriff")
do
    local m = Combat:Module({ Name = "Auto Kill", Desc = "Убийца атакует всех, шериф стреляет в убийцу", Callback = function(v) flags.autoKill=v end, Info = "В роли убийцы вы одновременно атакуете ножом всех живых участников раунда независимо от расстояния. Выбывшие игроки в лобби пропускаются. В роли шерифа или героя персонаж на несколько кадров перемещается вместе с убийцей, стреляет в упор и возвращается обратно. Так взаимное положение персонажей сохраняется даже на бегу и в прыжке. Между попытками есть пауза, поскольку сервер игнорирует выстрелы чаще одного раза в 3,2 секунды." })
    m:Setting{ Type = "Slider", Title = "Snap Height", Min = 5, Max = 9, Default = 5, Callback = function(v) Mono.SNAP_HEIGHT=v end }
    m:Setting{ Type = "Label", Wrap = true, Text = "Рекомендуемая высота — 5. По замерам автора попадания приходились на расстояние от 2,3 до 2,75 студов. Ближе 2,2 студов ствол может оказаться внутри модели, и игра пропустит попадание. Ствол выступает вперёд на 3,45 студа. При высоте 5 до цели остаётся 2,44 студа." }
    m:Setting{ Type = "Label", Wrap = true, Text = "Между выстрелами проходит 3,25 секунды. Сервер игнорирует выстрелы с интервалом меньше 3,2 секунды." }
end
do
    local m = Combat:Module({ Name = "Aimbot", Desc = "Наводит камеру на ближайшего противника", Hold = true, Callback = function(v) flags.aimbot=v end, Info = "Камера следит за ближайшим противником в круге прицела. Убийца может навестись на любого игрока, остальные — на убийцу. Если назначена клавиша, наведение работает при её удержании. Переключатель включает постоянное наведение. Радиус задаётся ползунком, а граница включается в разделе «Круг прицела»." })
    m:Setting{ Type = "Slider", Title = "FOV", Min = 40, Max = 400, Default = 120, Callback = function(v) aimFov=v end }
end
do
    local m = Combat:Module({ Name = "Silent Aim", Desc = "Направляет выстрелы и броски в цель", Callback = function(v) flags.silentAim=v end, Info = "Выстрелы и броски направляются на ближайшего игрока в круге прицела. В роли убийцы цель ненадолго фиксируется при броске ножа, даже если прицел сместился во время замаха. Шериф или герой при нажатии на спуск перемещается к цели для выстрела, поскольку игра проверяет положение стрелка. Радиус задаётся в настройках автонаведения." })
end
do
    local m = Combat:Module({ Name = "Show FOV Circle", Desc = "Показывает радиус наведения", Callback = function(v) flags.showFov=v end, Info = "Круг показывает границу области наведения. Он виден, пока включён хотя бы один режим наведения." })
end

Combat:Section("Sheriff")
do
    local m = Combat:Module({ Name = "Gun Through Walls", Desc = "Игнорирует преграды при выстреле", Callback = function(v) flags.gunWalls=v end, Info = "Выстрел проходит сквозь преграды. Если за стеной трудно точно навестись на игрока, выбирается ближайшая цель внутри круга автонаведения. Стрелять нужно самостоятельно." })
end
do
    local m = Combat:Module({ Name = "Dropped Gun ESP", Desc = "Выделяет выпавший пистолет шерифа", Callback = function(v) flags.gunEsp=v end, Info = "Подсвечивает пистолет шерифа, когда тот оказывается на земле." })
end
do
    local m = Combat:Module({ Name = "Gun ESP Distance", Desc = "Показывает расстояние до оружия", Callback = function(v) flags.gunEspDist=v end, Info = "Добавляет к подсветке выпавшего пистолета расстояние до него." })
end
do
    local m = Combat:Module({ Name = "Auto Grab Gun", Desc = "Подбирает оружие и возвращает вас назад", Callback = function(v) flags.autoGun=v end, Info = "Как только пистолет выпадает, персонаж подбирает его и возвращается на прежнее место." })
end
do
    local m = Combat:Module({ Name = "Grab Gun Now", Desc = "Подбирает выпавшее оружие один раз", Action = true, Callback = function()
        if findWeapon("Gun") then notify("У вас уже есть пистолет"); return end
        if not (droppedGun or findDroppedGun()) then notify("На карте нет выпавшего пистолета"); return end
        grabGunOnce()
    end, Info = "Однократно подбирает выпавший пистолет шерифа." })
end

Combat:Section("Murderer")
do
    local m = Combat:Module({ Name = "Knife Through Walls", Desc = "Брошенный нож проходит сквозь преграды", Callback = function(v) flags.knifeWalls=v end, Info = "Нож пролетает сквозь препятствия. Можно целиться в игрока или в точку на карте. Для броска нажмите кнопку самостоятельно." })
end
do
    local m = Combat:Module({ Name = "Instant Knife Throw", Desc = "Убирает замах и время полёта ножа", Callback = function(v) flags.instantKnife=v end, Info = "Нож попадает в цель сразу после нажатия. Стены по-прежнему останавливают нож, если выключена функция «Нож сквозь стены»." })
end

PlayerCat:Section("Movement")
do
    local m = PlayerCat:Module({ Name = "Fly", Desc = "Позволяет летать в любом направлении", Callback = function(v) flags.fly=v; if v then startFly() else stopFly() end end, Info = "Направление движения зависит от камеры. На клавиатуре используйте WASD для движения, пробел для подъёма и Ctrl для спуска. На телефоне используйте джойстик и кнопки подъёма и спуска сбоку экрана." })
    m:Setting{ Type = "Slider", Title = "Speed", Min = 20, Max = 250, Default = 60, Callback = function(v) flags.flySpeed=v end }
end
do
    local m = PlayerCat:Module({ Name = "Noclip", Desc = "Позволяет проходить через преграды", Callback = function(v) flags.noclip=v
        if not v then
            local ch=LocalPlayer.Character
            Mono.recollide(ch and ch:FindFirstChildOfClass("Humanoid"))
        end
    end, Info = "Персонаж проходит сквозь стены. Во время отбрасывания игрока этот режим включается автоматически." })
end
do
    local m = PlayerCat:Module({ Name = "Infinite Jump", Desc = "Позволяет прыгать без приземления", Callback = function(v) flags.infJump=v end, Info = "Повторяйте прыжок в любой момент, даже в воздухе." })
end
do
    local m = PlayerCat:Module({ Name = "Unlock Camera", Desc = "Снимает ограничение на отдаление камеры", Callback = function(v) flags.unlockCam=v; setUnlockCam(v) end, Info = "Камеру можно отдалить за обычный предел. При включённом проходе сквозь стены камера также проходит через преграды." })
end

PlayerCat:Section("Stats")
do
    local m = PlayerCat:Module({ Name = "Reset Character", Desc = "Перезапускает персонажа", Action = true, Callback = function()
        local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if h then h.Health=0 else notify("Ваш персонаж ещё не появился") end end, Info = "Ваш персонаж погибает и появляется заново." })
end

Visuals:Section("Player ESP")
do
    local m = Visuals:Module({ Name = "Nametag ESP", Desc = "Имя, дистанция и монеты за раунд", Callback = function(v) flags.espNames=v; if not v then pcall(Mono.setRobloxNames,false) end end, Info = "Показывает над каждым игроком его имя, расстояние до него и число монет, собранных за раунд." })
end
do
    local m = Visuals:Module({ Name = "Box ESP", Desc = "Обводит силуэты прямоугольником", Callback = function(v) flags.espBox=v end, Info = "Вокруг каждого игрока появляется плоская рамка. Её размер меняется вместе с позой персонажа." })
end
do
    local m = Visuals:Module({ Name = "3D Box ESP", Desc = "Рисует объёмную рамку вокруг игрока",
        Info = "Рамка из двенадцати рёбер повторяет габариты персонажа и поворачивается вместе с ним. Перспектива сохраняется на любом расстоянии.",
        Callback = function(v) flags.espBox3D=v end })
end
do
    local m = Visuals:Module({ Name = "Chams", Desc = "Выделяет силуэты за преградами", Callback = function(v) flags.espChams=v end, Info = "Цветной контур каждого персонажа виден сквозь стены и другие препятствия." })
    m:Setting{ Type = "Toggle", Title = "Fill Body", Default = false,
        Callback = function(v) flags.espFill=v end }
end
do
    local m = Visuals:Module({ Name = "Role Tags", Desc = "Меняет цвет подсветки в зависимости от роли", Callback = function(v) flags.espRoleTags=v end, Info = "Цвет подсветки зависит от роли. [У] обозначает убийцу, [Ш] — шерифа или героя, [М] — мирного игрока." })
end
do
    local m = Visuals:Module({ Name = "Avatar Icons", Desc = "Добавляет портрет к имени игрока",
        Callback = function(v) flags.espAvatar=v end, Info = "Портрет каждого игрока загружается один раз и сохраняется в карточке над персонажем." })
end
do
    local m = Visuals:Module({ Name = "Tracers", Desc = "Соединяет точку на экране с игроками",
        Callback = function(v) flags.espTracers=v end, Info = "От выбранной точки к каждому игроку идёт тонкая линия. Цвет зависит от роли." })
    m:Setting{ Type = "Dropdown", Title = "Origin",
        Values = { "Bottom", "Bottom Left", "Bottom Right", "Center", "Top", "Mouse" },
        Default = "Bottom", Callback = function(v) flags.espTracerFrom=v end }
end
do
    local m = Visuals:Module({ Name = "ESP Distance Limit", Desc = "Скрывает дальние подписи и линии",
        Callback = function(v) flags.espMaxDist = v and (Mono.espLimit or 250) or 0 end, Info = "Подписи и линии скрываются за выбранной границей. Если ограничение выключено, игроки видны на любой дистанции." })
    m:Setting{ Type = "Slider", Title = "Max Distance", Min = 25, Max = 1000, Default = 250,
        Callback = function(v) Mono.espLimit = v; if m:Get() then flags.espMaxDist = v end end }
end
do
    local m = Visuals:Module({ Name = "Skeleton ESP", Desc = "Показывает положение суставов", Callback = function(v) flags.espSkeleton=v end, Info = "Линии поверх персонажа соединяют суставы и повторяют его позу." })
end

do
    local FS = { prints = {}, last = setmetatable({}, { __mode = "k" }),
                 side = setmetatable({}, { __mode = "k" }),
                 folder = nil, life = 8, at = 0,
                 ray = RaycastParams.new() }
    FS.ray.FilterType = Enum.RaycastFilterType.Exclude

    function FS.tint(role)
        if role == "Murderer" then return Color3.fromRGB(255, 80, 80) end
        if isGunRole(role) then return Color3.fromRGB(90, 150, 255) end
        return Color3.fromRGB(95, 225, 125)
    end
    function FS.clear()
        for i = #FS.prints, 1, -1 do
            local e = FS.prints[i]
            pcall(function() e.part:Destroy() end)
            if e.toe then pcall(function() e.toe:Destroy() end) end
            FS.prints[i] = nil
        end
        table.clear(FS.last); table.clear(FS.side)
        if FS.folder then pcall(function() FS.folder:Destroy() end); FS.folder = nil end
    end
    function FS.drop(cf, col)
        if #FS.prints >= 220 then
            local old = table.remove(FS.prints, 1)
            if old then
                pcall(function() old.part:Destroy() end)
                if old.toe then pcall(function() old.toe:Destroy() end) end
            end
        end
        if not (FS.folder and FS.folder.Parent) then
            FS.folder = create("Folder", { Name = rnd(), Parent = workspace })
        end
        local part = create("Part", { Name = rnd(), Anchored = true, CanCollide = false,
            CanQuery = false, CanTouch = false, CastShadow = false,
            Size = Vector3.new(0.4, 0.07, 0.66), Material = Enum.Material.Neon,
            Color = col, Transparency = 0.15, CFrame = cf, Parent = FS.folder },
            { create("SpecialMesh", { MeshType = Enum.MeshType.Sphere }) })
        local toe = create("Part", { Name = rnd(), Anchored = true, CanCollide = false,
            CanQuery = false, CanTouch = false, CastShadow = false,
            Size = Vector3.new(0.26, 0.06, 0.2), Material = Enum.Material.Neon,
            Color = col, Transparency = 0.15,
            CFrame = cf * CFrame.new(0, 0, -0.46), Parent = FS.folder },
            { create("SpecialMesh", { MeshType = Enum.MeshType.Sphere }) })
        FS.prints[#FS.prints + 1] = { part = part, toe = toe, born = os.clock() }
    end

    bind(RunService.Heartbeat, function()
        if not flags.footsteps then
            if #FS.prints > 0 or FS.folder then FS.clear() end
            return
        end
        local now = os.clock()
        for i = #FS.prints, 1, -1 do
            local e = FS.prints[i]
            local age = now - e.born
            if age >= FS.life or not e.part.Parent then
                pcall(function() e.part:Destroy() end)
                if e.toe then pcall(function() e.toe:Destroy() end) end
                table.remove(FS.prints, i)
            else
                local t = 0.15 + 0.85 * (age / FS.life)
                e.part.Transparency = t
                if e.toe then e.toe.Transparency = t end
            end
        end
        if now - FS.at < 0.08 then return end
        FS.at = now
        local me = LocalPlayer.Character
        for _, plr in ipairs(Mono.plrs) do
            local ch, _, hrp = Mono.hasBody(plr)
            if (plr ~= LocalPlayer or flags.footMine) and ch then
                if hrp then
                    local pos = hrp.Position
                    local prev = FS.last[plr]
                    if not prev then
                        FS.last[plr] = pos
                    elseif (pos - prev).Magnitude >= 3.5 then
                        FS.last[plr] = pos
                        FS.ray.FilterDescendantsInstances = { ch, me, FS.folder }
                        local hit = workspace:Raycast(pos, Vector3.new(0, -8, 0), FS.ray)
                        if hit then
                            local n = hit.Normal
                            local travel = pos - prev
                            local look = (travel.Magnitude > 0.5) and travel.Unit or hrp.CFrame.LookVector
                            local fwd = look - n * look:Dot(n)
                            fwd = (fwd.Magnitude > 1e-3) and fwd.Unit or Vector3.new(0, 0, -1)
                            local side = fwd:Cross(n)
                            FS.side[plr] = not FS.side[plr]
                            local base = hit.Position + side * (FS.side[plr] and 0.3 or -0.3) + n * 0.045
                            FS.drop(CFrame.lookAt(base, base + fwd, n), FS.tint(Mono.espRole(plr)))
                        end
                    end
                end
            end
        end
    end)

    local m = Visuals:Module({ Name = "Footstep Trails",
        Desc = "Оставляет цветные следы за игроками",
        Callback = function(v) flags.footsteps = v; if not v then FS.clear() end end,
        Info = "Убийца оставляет красные следы, шериф и герой — синие, мирные игроки — зелёные. Встроенная способность «Следы» доступна только убийце и отмечает всех мирных одним цветом. Этот режим рисует отдельные следы, видимые только вам." })
    m:Setting{ Type = "Slider", Title = "Trail Length", Min = 3, Max = 30, Default = 8,
        Format = function(v) return v .. " с" end,
        Callback = function(v) FS.life = v end }
    m:Setting{ Type = "Toggle", Title = "Include My Own", Default = false,
        Callback = function(v) flags.footMine = v end }
end

Visuals:Section("World & Render")
do
    local m = Visuals:Module({ Name = "Coin ESP", Desc = "Отмечает несобранные монеты", Callback = function(v) flags.coinEsp=v end, Info = "Подсвечивает все монеты, которые ещё лежат на карте." })
end
do
    local m = Visuals:Module({ Name = "Trap ESP", Desc = "Показывает скрытые ловушки. Не проверено", Callback = function(v) flags.trapEsp=v end, Info = "Режим должен показывать невидимые ловушки убийцы сквозь стены, чтобы их можно было обойти. Ловушки встречаются редко, поэтому работу функции пока не удалось проверить." })
end
do
    local m = Visuals:Module({ Name = "Kill Feed", Desc = "Сообщает о каждом выбывшем игроке", Callback = function(v) flags.killFeed=v end, Info = "Уведомления о выбывании игроков приходят при любой роли, в том числе мирному игроку." })
end
do
    local m = Visuals:Module({ Name = "Fullbright", Desc = "Осветляет тёмные участки карты", Callback = function(v) flags.fullbright=v; setFullbright(v) end, Info = "Обеспечивает равномерное освещение на всей карте, включая тёмные участки." })
end
do
    local m = Visuals:Module({ Name = "FPS Boost", Desc = "Упрощает графику и отключает эффекты", Callback = function(v) flags.fpsBoost=v; setFPSBoost(v) end, Info = "Заменяет материалы однотонным пластиком, отключает текстуры, тени, частицы, наклейки, солнечные лучи, свечение и дымку. Это снижает нагрузку на сложных картах. Яркость сохраняется. Чтобы осветлить тёмную карту, включите «Яркое освещение». При выключении функции или закрытии скрипта изменения отменяются." })
end

local function targetList()
    local t = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then t[#t + 1] = p.Name end
    end
    if #t == 0 then t[1] = "(других игроков нет)" end
    return t
end
local function targetSetting(m)
    m.tpTarget = nil
    m:Setting{ Type = "Dropdown", Title = "Target", GetValues = targetList,
        Callback = function(v) m.tpTarget = v end }
end
local function targetOf(m)
    return resolvePlayer(m and m.tpTarget) or resolvePlayer(UI.tpPlayer)
end

Teleport:Section("Player Actions")
do
    local m
    m = Teleport:Module({ Name = "Teleport To Player", Desc = "Перемещает к выбранному игроку", Action = true, Callback = function()
        local p=targetOf(m)
        if not p then notify("Сначала выберите игрока"); return end
        local ch=p.Character; local h=ch and ch:FindFirstChildOfClass("Humanoid"); local root=(h and h.RootPart) or getHRP(ch)
        if not root then notify((p.DisplayName or p.Name).." выбыл из раунда. Перемещение недоступно."); return end
        if tpTo(root.Position) then notify("Перемещение к игроку "..(p.DisplayName or p.Name))
        else notify("Ваш персонаж ещё не появился") end end, Info = "Вы появляетесь чуть выше выбранного игрока." })
    targetSetting(m)
end
do
    local m
    m = Teleport:Module({ Name = "Fling Player", Desc = "Отбрасывает выбранного игрока", Action = true, Callback = function()
        local p=targetOf(m)
        if not p then notify("Сначала выберите игрока"); return end
        if not (p.Character and getHRP(p.Character)) then notify((p.DisplayName or p.Name).." выбыл из раунда. Отбрасывание недоступно."); return end
        notify("Отбрасывание игрока "..(p.DisplayName or p.Name))
        task.spawn(function()
            local ok,why=flingPlayer(p)
            if not ok and why then notify(why,4) end
        end) end, Info = "Выбранный игрок отлетает в сторону под действием игровой физики. Вы возвращаетесь на прежнее место." })
    targetSetting(m)
end
do
    local m
    m = Teleport:Module({ Name = "Loop Fling", Desc = "Повторяет отбрасывание после приземления",
        Callback = function(v)
            if not v then return end
            task.spawn(function()
                local lastWhy
                while m:Get() and not isDead() do
                    local p = targetOf(m)
                    if not p then
                        notify("Сначала выберите игрока")
                        m:Toggle(false)
                        break
                    end
                    if Mono.hasBody(LocalPlayer) and p.Character and getHRP(p.Character)
                        and not Mono.alreadyFlung(p) and not flinging and not Mono.teleporting() then
                        local ok, why = flingPlayer(p)
                        if ok then
                            lastWhy = nil
                        elseif why and why ~= lastWhy then
                            lastWhy = why
                            notify(why, 3)
                        end
                    end
                    task.wait(0.4)
                end
            end)
        end,
        Info = "Пока режим включён, выбранного игрока отбрасывает снова после каждого приземления. Если игрок ещё летит или падает за пределы карты, персонаж ждёт и не следует за ним вниз." })
    targetSetting(m)
end
do
    local m = Teleport:Module({ Name = "Fling All Players", Desc = "По очереди отбрасывает всех игроков", Action = true, Callback = flingAll, Info = "По очереди отбрасывает всех игроков на сервере и возвращает вас обратно." })
end
do
    local m = Teleport:Module({ Name = "Auto Fling Murderer", Desc = "Повторно отбрасывает убийцу", Callback = function(v) flags.autoFlingMurderer=v end, Info = "Пока функция включена, убийцу отбрасывает каждый раз, когда он появляется в поле зрения." })
end
do
    local m = Teleport:Module({ Name = "Auto Fling Sheriff", Desc = "Повторно отбрасывает игрока с пистолетом", Callback = function(v) flags.autoFlingSheriff=v end, Info = "Пока функция включена, игрока с пистолетом отбрасывает каждый раз, когда он появляется в поле зрения. Это может быть шериф или герой." })
end

Teleport:Section("Coins")
do
    local m = Teleport:Module({ Name = "Auto Collect Coins", Desc = "Ведёт персонажа от монеты к монете", Callback = function(v) flags.autoCoins=v; if v then if coinBagFull then notify("Сумка уже заполнена") else notify("Автосбор включён") end end end, Info = "Персонаж собирает монеты с обычной скоростью ходьбы. Сбор приостанавливается после гибели, в лобби и пока на карте нет монет. Когда сумка заполнена, сбор прекращается." })
end
do
    local m = Teleport:Module({ Name = "Teleport To Nearest Coin", Desc = "Перемещает к ближайшей монете", Action = true, Callback = function()
        local hrp=getHRP(LocalPlayer.Character)
        if not hrp then notify("Ваш персонаж ещё не появился"); return end
        local pool=coinCache
        if #pool==0 then pool=freshCoins() end
        local best,bd
        for _,c in ipairs(pool) do
            if c.Parent and not coinTaken(c) then
                local d=(c.Position-hrp.Position).Magnitude
                if not bd or d<bd then bd,best=d,c end
            end
        end
        if not best then notify("На карте нет монет"); return end
        if tpTo(best.Position) then notify("Вы у монеты") else notify("Ваш персонаж ещё не появился") end end, Info = "Однократно перемещает персонажа к ближайшей несобранной монете." })
end

Safety:Section("Protection")
do
    local m = Safety:Module({ Name = "Anti Fling", Desc = "Препятствует отбрасыванию персонажа", Callback = function(v) flags.antiFling=v
        if not v and Mono.antiFlingRestore then Mono.antiFlingRestore() end
    end, Info = "Отключает столкновения с другими игроками и возвращает вас на место при слишком резком перемещении. Защита от столкновений действует и в полёте. Возврат временно отключается между раундами, во время автосбора монет и сразу после телепортации, чтобы не мешать обычным перемещениям." })
end
do
    local m = Safety:Module({ Name = "Anti Trap", Desc = "Сохраняет скорость в ловушке. Не проверено", Callback = function(v) flags.antiTrap=v end, Info = "Режим должен отменять замедление при попадании в ловушку убийцы. Ловушки встречаются редко, поэтому работу функции пока не удалось проверить." })
end

Safety:Section("Awareness")
do
    local m = Safety:Module({ Name = "Murderer Notify", Desc = "Предупреждает о приближении убийцы", Callback = function(v) flags.murdererNotify=v end, Info = "Когда убийца подходит на расстояние до 50 студов, появляется уведомление с его именем и расстоянием. Новое предупреждение появится, только если он выйдет из этой зоны и вернётся." })
end
do
    local m = Safety:Module({ Name = "Anti AFK", Desc = "Предотвращает отключение за бездействие", Callback = function(v) flags.antiAfk=v end, Info = "Защищает от отключения через 20 минут бездействия. Примерно раз в две минуты Roblox сообщает о простое, и скрипт имитирует действие, сбрасывая таймер. Уведомление появляется только при первом срабатывании. Если в руках оружие, курсор слегка смещается, чтобы случайно не бросить нож." })
end

Utility:Section("Actions")
do
    Mono.origFps = (function()
        local ok, v = pcall(function()
            return UserSettings():GetService("UserGameSettings").FramerateCap
        end)
        if ok and type(v) == "number" and v >= 0 then return math.floor(v + 0.5) end
        if typeof(getfpscap) == "function" then
            local ok2, v2 = pcall(getfpscap)
            if ok2 and type(v2) == "number" and v2 >= 0 then return math.floor(v2 + 0.5) end
        end
        return nil
    end)()
    if Mono.origFps == nil then
        Mono.origFps = 0
        Fallback.note("Ограничение FPS", "Без лимита при отключении",
            "Исходный предел FPS неизвестен. При выключении лимит будет снят",
            {"Ограничение FPS"})
    end
    local value = 60
    local function apply(v)
        if typeof(setfpscap) ~= "function" then return end
        pcall(setfpscap, v)
    end
    local m = Utility:Module({ Name = "FPS Cap", Desc = "Снижает нагрев и расход заряда",
        Callback = function(on) apply(on and value or (Mono.origFps or 0)) end,
        Info = "Ограничивает частоту кадров, чтобы снизить нагрев и расход заряда телефона или ноутбука. Значение 0 снимает ограничение. Минимальный ненулевой предел составляет 5 кадров в секунду. При выключении восстанавливается прежнее ограничение, если его удалось определить." })
    m:Setting{ Type = "Slider", Title = "FPS Limit", Min = 0, Max = 360, Default = 60,
        Adjust = function(v) if v > 0 and v < 5 then return 5 end return v end,
        Format = function(v) return v == 0 and "Без лимита" or tostring(v) end,
        Callback = function(v) value = v; if m:Get() then apply(v) end end }
    m:Setting{ Type = "Label", Text = "0 снимает ограничение. Минимальный ненулевой предел — 5 кадров в секунду.", Wrap = true }
    if typeof(setfpscap) ~= "function" then
        Fallback.note("Ограничение FPS","Недоступно",
            "Среда не поддерживает изменение предела частоты кадров",
            {"Ограничение FPS"})
    end
end
do
    local m = Utility:Module({ Name = "Rejoin", Desc = "Повторно подключает к этому серверу", Action = true, Callback = rejoin, Info = "Повторно подключает к текущему серверу." })
end
do
    local m = Utility:Module({ Name = "Server Hop", Desc = "Ищет другой сервер со свободным местом", Action = true, Callback = serverHop, Info = "Выбирает самый заполненный из других серверов со свободными местами. Если за время подключения место займут, скрипт попробует следующий сервер." })
end

do
    local value = 16
    local apply = function(v) UI.walkSpeed=v; local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed=v end end
    local m = PlayerCat:Module({ Name = "Walk Speed", Desc = "Меняет скорость передвижения", Callback = function(on)
        apply(on and value or 16)
    end, Info = "Задаёт скорость передвижения. По умолчанию используется 16. Слишком высокая скорость может привести к отключению от сервера." })
    m:Setting{ Type = "Slider", Title = "Walk Speed", Min = 16, Max = 120, Default = 16,
        Callback = function(v) value = v; if m:Get() then apply(v) end end }
end
do
    local value = 50
    local apply = function(v) local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h.UseJumpPower=true;h.JumpPower=v end end
    local m = PlayerCat:Module({ Name = "Jump Power", Desc = "Меняет высоту прыжка", Callback = function(on)
        apply(on and value or 50)
    end, Info = "Чем выше значение, тем выше прыжок. По умолчанию используется 50. Слишком высокие прыжки заметны другим игрокам." })
    m:Setting{ Type = "Slider", Title = "Jump Power", Min = 50, Max = 250, Default = 50,
        Callback = function(v) value = v; if m:Get() then apply(v) end end }
end
do
    local value = 70
    local apply = function(v) pcall(function() Camera.FieldOfView=v end) end
    local m = Visuals:Module({ Name = "Field of View", Desc = "Расширяет поле зрения камеры", Callback = function(on)
        apply(on and value or 70)
    end, Info = "Меняет угол обзора камеры только на вашем экране. Стандартное значение — 70°. Данные на сервере сохраняются без изменений." })
    m:Setting{ Type = "Slider", Title = "Field of View", Min = 70, Max = 120, Default = 70,
        Callback = function(v) value = v; if m:Get() then apply(v) end end }
end

Menu.TargetChanged = function(name, on)
    UI.tpPlayer = on and name or nil
end

local roleNames = { Murderer = "Убийца", Sheriff = "Шериф", Hero = "Герой",
    Innocent = "Мирный", Lobby = "Лобби", Spectator = "Зритель", Unknown = "Неизвестно" }
local perkNames = { Haste = "Спешка", Ninja = "Ниндзя", Ghost = "Призрак", Sprint = "Рывок",
    Sleight = "Ловкость рук", Trap = "Ловушка", FakeGun = "Муляж пистолета", Xray = "Рентген",
    ["X-Ray"] = "Рентген", Footsteps = "Следы", None = "Нет", Default = "Обычная" }
Menu.DetailExtra = function(p)
    local rd = roundData(p)
    local role = roleOf(p)
    local perk = tostring((rd and rd.Perk) or p:GetAttribute("EquippedPerk") or "?")
    return {
        { Section = "MM2", Rows = {
            { "Роль",     (roleNames[role] or role or "?") .. ((rd and rd.Dead) and "  (выбыл)" or "") },
            { "Уровень",    tostring(p:GetAttribute("Level") or "?") },
            { "Престиж", tostring(p:GetAttribute("Prestige") or "?") },
            { "Опыт",       tostring(p:GetAttribute("XP") or "?") },
            { "Способность", perkNames[perk] or perk },
            { "Нож",    tostring(p:GetAttribute("EquippedKnife") or "?"), true },
            { "Пистолет",      tostring(p:GetAttribute("EquippedGun") or "?"), true },
        } },
    }
end

Menu.onDestroy = function()
    Unloaded = true
    ChileAccess.close()
    if ChileAccess.unload then pcall(ChileAccess.unload) return end
    pcall(function() for _, c in ipairs(conns) do c:Disconnect() end end)
    table.clear(conns)
    pcall(function() Mono.clearDrawn() end)
end

Mono.requestUnload = function()
    Menu:Confirm({
        Title = "Закрыть CHILE PROJECT?",
        Body = "Все функции отключатся. Скорость, высота прыжка, камера и освещение вернутся к исходным значениям. Позже скрипт можно запустить снова.",
        ConfirmText = "Закрыть",
        CancelText = "Отмена",
        OnConfirm = function() Menu:Destroy() end,
    })
end
Menu.onCloseRequest = Mono.requestUnload

pcall(function()
    -- Доступен локальный путь выгрузки, даже если нет общей таблицы.
    ChileAccess.unload = function()
        if Mono.unloading then return end
        Mono.unloading = true
        ChileAccess.close()
        pcall(function()
            for _, m in ipairs(Menu.allModules) do
                if not m.action and m.state then pcall(function() m:Toggle(false) end) end
            end
        end)
        task.wait()
        task.wait()
        Unloaded = true
        pcall(function() Mono.setRobloxNames(false) end)
        pcall(function() setCamThruWalls(false) end)
        pcall(function() setUnlockCam(false) end)
        pcall(function() stopFly() end)
        pcall(function() setFullbright(false) end)
        pcall(function() setFPSBoost(false) end)
        pcall(function() if Mono.antiFlingRestore then Mono.antiFlingRestore() end end)
        pcall(function()
            local ch = LocalPlayer.Character
            Mono.recollide(ch and ch:FindFirstChildOfClass("Humanoid"), true)
        end)
        pcall(function() for _, c in ipairs(conns) do c:Disconnect() end end)
        table.clear(conns)
        pcall(function() Mono.clearDrawn() end)
        pcall(function() if typeof(cleardrawcache) == "function" then cleardrawcache() end end)
        pcall(function() if Menu._releaseWheel then Menu._releaseWheel() end end)
        pcall(function() game:GetService("ContextActionService"):UnbindAction("MonoWheelSink") end)
        if GENV then
        pcall(function() if GENV.MONOUI_CLEANUP then GENV.MONOUI_CLEANUP() end end)
        pcall(function() if GENV.__mono_gui then GENV.__mono_gui:Destroy() end end)
        end
        pcall(function() for _, g in ipairs(TRACKED) do pcall(function() g:Destroy() end) end end)
        table.clear(TRACKED)
        if not GENV or GENV.MONO_Unload ~= ChileAccess.unload then return end
        GENV.MONO_Unload = nil
        GENV.MONOUI = nil
        GENV.__mono_gui = nil
        GENV.MONOUI_CLEANUP = nil
        GENV.MONO_GUIS = nil
    end
    if GENV then GENV.MONO_Unload = ChileAccess.unload end
end)

Mono.menuKey = "RightShift"
Mono.keyPretty = {
    RightShift = "Правый Shift", LeftShift = "Левый Shift",
    RightControl = "Правый Ctrl", LeftControl = "Левый Ctrl",
    RightAlt = "Правый Alt", LeftAlt = "Левый Alt",
    MouseButton1 = "ЛКМ", MouseButton2 = "ПКМ", MouseButton3 = "СКМ",
    Space = "Пробел", Return = "Enter", Up = "↑", Down = "↓", Left = "←", Right = "→",
}
function Mono.keyName()
    local n = Mono.menuKey
    if not n then return "клавиша не назначена" end
    return Mono.keyPretty[n] or n
end
do
    bind(UserInputService.InputBegan, function(i, gp)
        if gp or isDead() then return end
        if Mono.menuKey and i.KeyCode.Name == Mono.menuKey then
            if Menu.minimized then Menu:Restore() else Menu:Minimize() end
        end
    end)
    table.insert(Menu.uiSettings, { Type = "Section", Text = "МЕНЮ" })
    table.insert(Menu.uiSettings, { Type = "Keybind", Title = "Menu Toggle Key",
        Default = "RightShift",
        Callback = function(v)
            Mono.menuKey = v
            if Mono.onMenuKey then pcall(Mono.onMenuKey) end
        end })
end

do
    Mono.DIR = "Mono MM2"
    Mono.STATE = Mono.DIR .. "/settings.txt"

    function Mono.ensureFolder()
        if typeof(makefolder) ~= "function" or typeof(isfolder) ~= "function" then return false end
        local ok = pcall(function()
            if not isfolder(Mono.DIR) then makefolder(Mono.DIR) end
            if not isfolder(Mono.DIR .. "/configs") then makefolder(Mono.DIR .. "/configs") end
        end)
        if not ok then return false end
        local ok2, there = pcall(isfolder, Mono.DIR)
        return ok2 and there == true
    end

    function Mono.readState()
        if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" then return nil end
        local okf, there = pcall(isfile, Mono.STATE)
        if not (okf and there) then return nil end
        local ok, raw = pcall(readfile, Mono.STATE)
        if not (ok and type(raw) == "string") then return nil end
        return raw:lower():match("tutorial_completed%s*=%s*(%a+)") == "true"
    end

    function Mono.writeState(done)
        if typeof(writefile) ~= "function" then return false end
        return (pcall(writefile, Mono.STATE,
            "tutorial_completed = " .. (done and "true" or "false") .. "\n"))
    end

    do
        local folderOk = Mono.ensureFolder()
        local state = folderOk and Mono.readState() or nil
        if folderOk and state == nil then
            if Mono.writeState(false) then state = false end
        end
        Mono.fileOk = folderOk and state ~= nil
        Mono.tutorialDone = (state == true)
        if not Mono.fileOk then
            Fallback.note("Обучение", "При каждом запуске",
                "Не удалось создать папку или файл настроек. Нельзя сохранить отметку о прохождении обучения",
                { "Обучение", "профили", "автосохранение" })
        end
    end

    local function firstRun()
        return not Mono.tutorialDone
    end

    local function catButton(name)
        for _, c in ipairs(Menu.categories) do
            if c.name == name then return c.button end
        end
    end
    local function moduleRow(name)
        for _, m in ipairs(Menu.allModules) do
            if m.name == name then return m.row end
        end
    end
    local function moduleBit(name, kind)
        for _, m in ipairs(Menu.allModules) do
            if m.name == name then
                if kind == "chip" then return m.chip end
                if kind == "star" then return m.starImg and m.starImg.Parent end
                return m.row
            end
        end
    end
    local function iconAt(row, i)
        if not row then return nil end
        local b = {}
        for _, c in ipairs(row:GetChildren()) do if c:IsA("TextButton") then b[#b + 1] = c end end
        table.sort(b, function(x, y) return x.LayoutOrder < y.LayoutOrder end)
        return b[i]
    end
    local function topIconAt(i) return iconAt(Menu.midIcons, i) end
    local function winIconAt(i) return iconAt(Menu.winIcons, i) end
    local function tabButton(name)
        for _, t in ipairs(Menu.tabs) do
            if t.name == name then return t.button end
        end
    end

    Menu:AddTourStep({ Title = "CHILE PROJECT",
        Body = "Короткий обзор меню. Его можно пропустить и снова открыть в настройках.",
        Target = nil })
    Menu:AddTourStep({ Title = "Категории",
        Body = "Функции разбиты на группы «Бой», «Персонаж», «Подсветка», «Телепорт», «Защита» и «Прочее».",
        Target = function() return catButton("Combat") end })
    Menu:AddTourStep({ Title = "Включение функций",
        Body = "Нажмите на строку функции или на переключатель справа.",
        Before = function() local c = catButton("Combat") if c then Menu:SelectCategory(Menu.categories[2]) end end,
        Target = function() return moduleRow("Auto Kill") end })
    Menu:AddTourStep({ Title = "Горячие клавиши",
        Body = "На компьютере нажмите значок клавиатуры и выберите клавишу. Правый щелчок сбросит назначение.",
        Target = function() return moduleBit("Auto Kill", "chip") end })
    Menu:AddTourStep({ Title = "Настройка функции",
        Body = "Нажмите на три точки, чтобы открыть полное описание и параметры функции.",
        Target = function()
            local m = moduleRow("Auto Kill")
            if not m then return end
            for _, c in ipairs(m:GetChildren()) do
                if c:IsA("TextButton") and c.AbsoluteSize.X <= 40
                    and c.AbsolutePosition.X > m.AbsolutePosition.X + m.AbsoluteSize.X - 44 then return c end
            end
            return m
        end })
    Menu:AddTourStep({ Title = "Избранное",
        Body = "Нажмите на звезду возле функции. Она появится в категории «Избранное» в начале списка.",
        Target = function() return moduleBit("Auto Kill", "star") end })
    Menu:AddTourStep({ Title = "Обновление",
        Body = "Кнопка обновляет текущую вкладку. На вкладке «Модули» она также очищает строку поиска.",
        Target = function() return topIconAt(1) end })
    Menu:AddTourStep({ Title = "Компактный вид",
        Body = "Строки станут короче, а панель категорий скроется. Нажмите эту кнопку ещё раз, чтобы вернуть полный вид.",
        Target = function() return topIconAt(2) end })
    Menu:AddTourStep({ Title = "Настройки",
        Body = "Здесь можно выбрать цвет акцента, шрифт, размер текста, расположение элементов, прозрачность и размер окна.",
        Target = function() return tabButton("Settings") end })
    Menu:AddTourStep({ Title = "Свернуть",
        Body = "Вместо меню останется значок CHILE PROJECT. Перетащите его в удобное место или нажмите, чтобы вернуть меню.",
        Target = function() return winIconAt(1) end })
    Menu:AddTourStep({ Title = "На весь экран",
        Body = "Окно займёт весь экран. Нажмите ещё раз, чтобы вернуть прежний размер.",
        Target = function() return winIconAt(2) end })
    Menu:AddTourStep({ Title = "Закрыть",
        Body = "Скрипт завершит работу, выключит функции и отменит внесённые изменения.",
        Target = function() return winIconAt(3) end })
    Menu:AddTourStep({ Title = "Всё готово",
        Body = Mono.keyName() .. " скрывает и открывает меню. Назначить другую клавишу можно в настройках.",
        Target = nil })

    if typeof(writefile)~="function" or typeof(readfile)~="function" or typeof(listfiles)~="function" then
        Fallback.note("Настройки","Только на время игры",
            "Нет доступа к файлам. Настройки сохраняются до выхода из игры",
            {"Профили","автосохранение","повторное обучение при запуске"})
    end

    local AS = { path = Mono.DIR .. "/autosave.json", on = false, pending = false }
    function AS.write(now)
        if not AS.on then return end
        if now then
            AS.pending = false
            pcall(function() writefile(AS.path, HttpService:JSONEncode(Menu:GetConfig())) end)
            return
        end
        if AS.pending then return end
        AS.pending = true
        task.delay(0.4, function()
            AS.pending = false
            if not AS.on then return end
            pcall(function() writefile(AS.path, HttpService:JSONEncode(Menu:GetConfig())) end)
        end)
    end
    function AS.load()
        local ok, raw = pcall(readfile, AS.path)
        if not ok or not raw then return false end
        local okd, data = pcall(function() return HttpService:JSONDecode(raw) end)
        if not okd then return false end
        Menu:LoadConfig(data)
        return true
    end

    function AS.clear()
        if typeof(delfile) ~= "function" then return false end
        if typeof(isfile) == "function" then
            local ok, there = pcall(isfile, AS.path)
            if not (ok and there) then return false end
        end
        return (pcall(delfile, AS.path))
    end

    Menu.onStateChanged = function() AS.write() end

    table.insert(Menu.uiSettings, { Type = "Toggle", Title = "Auto Save Toggles", Default = false,
        Info = "Автосохранение",
        Callback = function(v)
            AS.on = v
            if v then
                AS.write(true)
                notify("Автосохранение включено. Положение переключателей сохранится при изменении.", 3)
            else
                AS.clear()
                notify("Автосохранение выключено. Сохранённые состояния удалены.", 3)
            end
        end })
    local function execName()
        local name
        if typeof(identifyexecutor)=="function" then
            local ok,a,b=pcall(identifyexecutor)
            if ok and type(a)=="string" and a~="" then
                name=a
                if type(b)=="string" and b~="" then name=name.." "..b end
            end
        end
        if not name and typeof(getexecutorname)=="function" then
            local ok,a=pcall(getexecutorname)
            if ok and type(a)=="string" and a~="" then name=a end
        end
        return name or "не определена"
    end

    local function showCompat()
        local body=Fallback.text()
        local tag="\n\nСреда запуска — "..execName()
        if not body then
            Menu:Notify({ Title = "Совместимость", Duration = 6,
                Content = "Среда поддерживает все компоненты CHILE PROJECT. Ограничений нет."..tag })
            return
        end
        Menu:Notify({ Title = "Часть функций ограничена", Duration = 18,
            Content = "Часть возможностей среды недоступна. Используются запасные режимы.\n\n"
                .. body .. "\n\nЭтот отчёт можно открыть в настройках."..tag })
    end
    Mono.showCompat = showCompat

    table.insert(Menu.uiSettings, { Type = "Section", Text = "СБРОС" })
    table.insert(Menu.uiSettings, { Type = "Button", Title = "Clear All Keybinds",
        Callback = function()
            for _, mm in ipairs(Menu.allModules) do mm:SetBind(nil) end
            notify("Горячие клавиши сброшены", 3)
        end })
    table.insert(Menu.uiSettings, { Type = "Button", Title = "Unfavorite All",
        Callback = function()
            for _, mm in ipairs(Menu.allModules) do mm:SetFavorite(false) end
        end })
    table.insert(Menu.uiSettings, { Type = "Button", Title = "Reset All Settings",
        Callback = function()
            Menu:Confirm({
                Title = "Сбросить настройки?",
                Body = "Оформление, расположение элементов и управление вернутся к исходным значениям. Горячие клавиши, избранное, профили и включённые функции сохранятся.",
                ConfirmText = "Сбросить",
                CancelText = "Отмена",
                OnConfirm = function()
                    Menu:ResetSettings()
                    notify("Настройки сброшены", 3)
                end,
            })
        end })

    table.insert(Menu.uiSettings, { Type = "Section", Text = "ДЕЙСТВИЯ" })
    table.insert(Menu.uiSettings, { Type = "Button", Title = "Compatibility Report",
        Callback = function() Menu:CloseDrawer(); task.delay(0.25, showCompat) end })
    table.insert(Menu.uiSettings, { Type = "Button", Title = "Replay Tour",
        Callback = function()
            Menu:CloseDrawer()
            for _, t in ipairs(Menu.tabs) do
                if t.name == "Modules" then Menu:SelectTab(t) break end
            end
            task.delay(0.4, function() Menu:StartTour() end)
        end })
    table.insert(Menu.uiSettings, { Type = "Button", Title = "Unload Mono",
        Callback = function() Menu:CloseDrawer(); task.delay(0.28, Mono.requestUnload) end })

    task.delay(1.2, function()
        if ChileAccess.closed then return end
        local okf, there = pcall(function()
            return typeof(isfile) == "function" and isfile(AS.path) == true
        end)
        if okf and there then
            for _, cfg in ipairs(Menu.uiSettings) do
                if cfg.Title == "Auto Save Toggles" then cfg.Value = true end
            end
            AS.on = true
            if AS.load() then notify("Состояния переключателей восстановлены", 3) end
        end
    end)

    Menu.onTourEnd = function()
        Mono.tutorialDone = true
        Mono.writeState(true)
    end

    if firstRun() then
        task.delay(0.9, function() Menu:StartTour() end)
    else
        Mono.greet = notify("Меню открыто. Скрыть — " .. Mono.keyName(), 4)
        Mono.onMenuKey = function()
            local g = Mono.greet
            if g and g.SetContent then
                pcall(function() g:SetContent("Меню открыто. Скрыть — " .. Mono.keyName()) end)
            end
        end
    end
    if Fallback.n > 0 then
        task.delay(2.4, function() if Mono.showCompat then Mono.showCompat() end end)
    end
end

task.delay(0.25, function()
    if Unloaded then return end
    pcall(function() Menu:Refresh(false) end)
    pcall(function() Menu:Present() end)
end)
