print("[Rivals] 1/4 script started")
-- wait for the game, so the hooks and the menu start from a finished load
if not game:IsLoaded() then
    game.Loaded:Wait()
end
do
    local players = game:GetService("Players")
    local waited = 0
    while not players.LocalPlayer and waited < 10 do
        task.wait(0.1)
        waited += 0.1
    end
    pcall(function()
        game:GetService("ReplicatedStorage"):WaitForChild("Modules", 10)
    end)
    task.wait(1)
end
-- Rivals features inside the Skid Hub (Christmas) menu. The menu library is embedded, nothing is downloaded for it.
local SkidLib
do
    pcall(function()
        if getgenv().Library and type(getgenv().Library.Unload) == "function" then
            getgenv().Library:Unload()
        end
    end)
    getgenv().ChristmasAutoWindow = false
local function LoadChristmasUI()



-- Variables 
    -- Services
    local InputService, HttpService, GuiService, RunService, Stats, CoreGui, TweenService, SoundService, Workspace, Players = game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("GuiService"), game:GetService("RunService"), game:GetService("Stats"), game:GetService("CoreGui"), game:GetService("TweenService"), game:GetService("SoundService"), game:GetService("Workspace"), game:GetService("Players")
    local Camera, lp, gui_offset = Workspace.CurrentCamera, Players.LocalPlayer, GuiService:GetGuiInset().Y
    local mouse = lp:GetMouse()
    -- Hidden UI: use the executor's hidden container when it has one, CoreGui otherwise.
    local HiddenParent = CoreGui
    pcall(function()
        if type(gethui) == "function" then
            local hidden = gethui()
            if hidden then HiddenParent = hidden end
        end
    end)

    -- Data types
    local vec2, vec3, dim2, dim, rect, dim_offset = Vector2.new, Vector3.new, UDim2.new, UDim.new, Rect.new, UDim2.fromOffset

    -- Extra data types
    local color, rgb, hex, hsv, rgbseq, rgbkey, numseq, numkey = Color3.new, Color3.fromRGB, Color3.fromHex, Color3.fromHSV, ColorSequence.new, ColorSequenceKeypoint.new, NumberSequence.new, NumberSequenceKeypoint.new
-- 

-- Library init
    getgenv().Library = {
        Directory = "xezios",
        Folders = {
            "/fonts",
            "/configs",
        },
        Christmas = true,
        Flags = {},
        ConfigFlags = {},
        Connections = {},   
        Notifications = {Notifs = {}},
        OpenElement = {}; -- type: table or userdata
    }

    local themes = {
        preset = {
            accent = rgb(240, 56, 72),
            window_outline = rgb(0, 0, 0),
            inline = rgb(26, 34, 29),
            background = rgb(14, 22, 18),
            visible_backgrounds = rgb(18, 27, 21),
            text_color = rgb(248, 242, 228),
            glow = rgb(60, 230, 130),
            deselected = rgb(112, 136, 118),
        },
        utility = {},
        gradients = {
            Selected = {};
            Deselected = {};
        },
    }

    for theme,color in themes.preset do 
        themes.utility[theme] = {
            BackgroundColor3 = {}; 	
            TextColor3 = {};
            ImageColor3 = {};
            ScrollBarImageColor3 = {};
            Color = {};
        }
    end 

    local Keys = {
        [Enum.KeyCode.LeftShift] = "LS",
        [Enum.KeyCode.RightShift] = "RS",
        [Enum.KeyCode.LeftControl] = "LC",
        [Enum.KeyCode.RightControl] = "RC",
        [Enum.KeyCode.Insert] = "INS",
        [Enum.KeyCode.Backspace] = "BS",
        [Enum.KeyCode.Return] = "Ent",
        [Enum.KeyCode.LeftAlt] = "LA",
        [Enum.KeyCode.RightAlt] = "RA",
        [Enum.KeyCode.CapsLock] = "CAPS",
        [Enum.KeyCode.One] = "1",
        [Enum.KeyCode.Two] = "2",
        [Enum.KeyCode.Three] = "3",
        [Enum.KeyCode.Four] = "4",
        [Enum.KeyCode.Five] = "5",
        [Enum.KeyCode.Six] = "6",
        [Enum.KeyCode.Seven] = "7",
        [Enum.KeyCode.Eight] = "8",
        [Enum.KeyCode.Nine] = "9",
        [Enum.KeyCode.Zero] = "0",
        [Enum.KeyCode.KeypadOne] = "Num1",
        [Enum.KeyCode.KeypadTwo] = "Num2",
        [Enum.KeyCode.KeypadThree] = "Num3",
        [Enum.KeyCode.KeypadFour] = "Num4",
        [Enum.KeyCode.KeypadFive] = "Num5",
        [Enum.KeyCode.KeypadSix] = "Num6",
        [Enum.KeyCode.KeypadSeven] = "Num7",
        [Enum.KeyCode.KeypadEight] = "Num8",
        [Enum.KeyCode.KeypadNine] = "Num9",
        [Enum.KeyCode.KeypadZero] = "Num0",
        [Enum.KeyCode.Minus] = "-",
        [Enum.KeyCode.Equals] = "=",
        [Enum.KeyCode.Tilde] = "~",
        [Enum.KeyCode.LeftBracket] = "[",
        [Enum.KeyCode.RightBracket] = "]",
        [Enum.KeyCode.RightParenthesis] = ")",
        [Enum.KeyCode.LeftParenthesis] = "(",
        [Enum.KeyCode.Semicolon] = ",",
        [Enum.KeyCode.Quote] = "'",
        [Enum.KeyCode.BackSlash] = "\\",
        [Enum.KeyCode.Comma] = ",",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Slash] = "/",
        [Enum.KeyCode.Asterisk] = "*",
        [Enum.KeyCode.Plus] = "+",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Backquote] = "`",
        [Enum.UserInputType.MouseButton1] = "MB1",
        [Enum.UserInputType.MouseButton2] = "MB2",
        [Enum.UserInputType.MouseButton3] = "MB3",
        [Enum.KeyCode.Escape] = "ESC",
        [Enum.KeyCode.Space] = "SPC",
    }
    
    Library.__index = Library

    pcall(function()
        if not makefolder then return end
        if isfolder and not isfolder(Library.Directory) then makefolder(Library.Directory) end
        for _,path in Library.Folders do
            local p = Library.Directory .. path
            if not (isfolder and isfolder(p)) then makefolder(p) end
        end
    end)

    local Flags = Library.Flags
    local ConfigFlags = Library.ConfigFlags
    local Notifications = Library.Notifications 
--

-- Library functions 
    -- Misc functions
        function Library:GetTransparency(obj)
            if obj:IsA("Frame") then
                return {"BackgroundTransparency"}
            elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                return { "BackgroundTransparency", "ImageTransparency" }
            elseif obj:IsA("ScrollingFrame") then
                return { "BackgroundTransparency", "ScrollBarImageTransparency" }
            elseif obj:IsA("TextBox") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif obj:IsA("UIStroke") then 
                return { "Transparency" }
            end 

            return nil
        end

        function Library:Tween(Object, Properties, Info)
            local tween = TweenService:Create(Object, Info or TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut, 0, false, 0), Properties)
            tween:Play()
            return tween
        end

        function Library:Fade(obj, prop, vis, speed)
            if not (obj and prop) then
                return
            end

            local OldTransparency = obj[prop]
            obj[prop] = vis and 1 or OldTransparency

            local Tween = Library:Tween(obj, { [prop] = vis and OldTransparency or 1 }, TweenInfo.new(speed or 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut, 0, false, 0))

            Library:Connection((Tween or Library:Tween(Items.Window, {}, TweenInfo.new(0.25))).Completed, function()
                if not vis then
                    task.wait()
                    obj[prop] = OldTransparency
                end
            end)

            return Tween
        end

        function Library:Resizify(Parent)
            local UIS = game:GetService("UserInputService")
            local Camera = workspace.CurrentCamera

            -- === RESIZE HANDLE ===
            local mobile = UIS.TouchEnabled
            local Resizing = Library:Create("TextButton", {
                AnchorPoint = Vector2.new(1, 1);
                Position = dim2(1, 0, 1, 0);
                Size = mobile and dim2(0, 36, 0, 36) or dim2(0, 12, 0, 12); -- Larger handle for mobile
                BorderSizePixel = 0;
                BackgroundTransparency = mobile and 0.85 or 1;
                Text = "";
                Parent = Parent;
                ZIndex = 999;
                AutoButtonColor = false;
            })

            -- Optional for visual edge: 
            if mobile then Resizing.BackgroundColor3 = Color3.fromRGB(180,180,180) end

            local IsResizing = false
            local StartInputPos
            local StartSize

            local MIN_SIZE = mobile and Vector2.new(220, 160) or Vector2.new(180, 120) -- Larger min for mobile

            local function beginResize(input)
                IsResizing = true
                StartInputPos = input.Position
                StartSize = Parent.Size
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        IsResizing = false
                    end
                end)
            end

            -- INPUT BEGIN
            Resizing.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    beginResize(input)
                end
            end)

            -- INPUT END
            Resizing.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    IsResizing = false
                end
            end)
            
            -- INPUT MOVE (Mouse or Touch)
            UIS.InputChanged:Connect(function(input)
                if not IsResizing then return end
                if input.UserInputType ~= Enum.UserInputType.MouseMovement
                and input.UserInputType ~= Enum.UserInputType.Touch then return end

                local delta = input.Position - StartInputPos
                local viewport = Camera.ViewportSize

                local newX = math.clamp(
                    StartSize.X.Offset + delta.X,
                    MIN_SIZE.X,
                    viewport.X - Parent.AbsolutePosition.X
                )

                local newY = math.clamp(
                    StartSize.Y.Offset + delta.Y,
                    MIN_SIZE.Y,
                    viewport.Y - Parent.AbsolutePosition.Y
                )

                Parent.Size = UDim2.fromOffset(newX, newY)
            end)
        end

        -- Improved Hovering for mobile input
        function Library:Hovering(Object)
            local x, y

            if InputService.TouchEnabled then
                -- On mobile, check latest touch location (or last mouse location as a fallback)
                local lastTouch = nil
                for _, input in ipairs(InputService:GetTouches()) do
                    lastTouch = input 
                    break
                end
                if lastTouch then
                    x, y = lastTouch.Position.X, lastTouch.Position.Y
                else
                    local touchPos = InputService:GetMouseLocation() -- fallback (usually Tap/Mouse location)
                    x, y = touchPos.X, touchPos.Y
                end
            end

            if not x or not y then
                if mouse then
                    x, y = mouse.X, mouse.Y
                else
                    -- fallback: try MouseLocation for both pc/mobile
                    if InputService then
                        local pos = InputService:GetMouseLocation()
                        x, y = pos.X, pos.Y
                    else
                        return false
                    end
                end
            end

            if type(Object) == "table" then
                for _, obj in pairs(Object) do
                    if obj and Library:Hovering(obj) then
                        return true
                    end
                end
                return false
            end

            if not Object or not Object.AbsolutePosition then
                return false
            end

            local pos = Object.AbsolutePosition
            local size = Object.AbsoluteSize

            return (
                x >= pos.X and x <= pos.X + size.X and
                y >= pos.Y and y <= pos.Y + size.Y
            )
        end

        -- Update Draggify for mobile: handles both mouse, touch without clamping to screen bounds
        function Library:Draggify(Parent)
            local Dragging = false
            local StartPos, StartInput
            local Camera = workspace.CurrentCamera
            local UIS = game:GetService("UserInputService")

            local function beginDrag(input)
                Dragging = true
                StartInput = input.Position
                StartPos = Parent.Position
                -- For mobile, properly end drag on touch end
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        Dragging = false
                    end
                end)
            end

            Parent.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    beginDrag(input)
                end
            end)

            Parent.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    Dragging = false
                end
            end)

            UIS.InputChanged:Connect(function(input)
                if not Dragging then return end
                if input.UserInputType ~= Enum.UserInputType.MouseMovement
                and input.UserInputType ~= Enum.UserInputType.Touch then return end

                local delta = input.Position - StartInput
                local newX = StartPos.X.Offset + delta.X
                local newY = StartPos.Y.Offset + delta.Y

                -- No clamping, allow dragging through/outside the screen
                Parent.Position = UDim2.new(0, newX, 0, newY)
            end)

            -- Fallback for legacy InputService or multi-touch cases
            Library:Connection(InputService.InputChanged, function(Input, game_event) 
                if Dragging and (
                        Input.UserInputType == Enum.UserInputType.MouseMovement or
                        (Input.UserInputType == Enum.UserInputType.Touch)
                    ) then
                    if not StartPos or not StartInput then return end

                    local newX = StartPos.X.Offset + (Input.Position.X - StartInput.X)
                    local newY = StartPos.Y.Offset + (Input.Position.Y - StartInput.Y)

                    -- No clamping here either
                    Parent.Position = UDim2.new(0, newX, 0, newY)
                end
            end)
        end 


        function Library:Convert(str)
            local Values = {}

            for Value in string.gmatch(str, "[^,]+") do
                table.insert(Values, tonumber(Value))
            end

            if #Values == 4 then              
                return unpack(Values)
            else
                return
            end
        end
        
        function Library:Lerp(start, finish, t)
            t = t or 1 / 8

            return start * (1 - t) + finish * t
        end

        function Library:ConvertEnum(enum)
            local EnumParts = {}
            
            for part in string.gmatch(enum, "[%w_]+") do
                table.insert(EnumParts, part)
            end
        
            local EnumTable = Enum

            for i = 2, #EnumParts do
                local EnumItem = EnumTable[EnumParts[i]]
        
                EnumTable = EnumItem
            end
            
            return EnumTable
        end

        function Library:ConvertHex(color, alpha)
            local r = math.floor(color.R * 255)
            local g = math.floor(color.G * 255)
            local b = math.floor(color.B * 255)
            local a = alpha and math.floor(alpha * 255) or 255
            return string.format("#%02X%02X%02X%02X", r, g, b, a)
        end

        function Library:ConvertFromHex(color)
            color = color:gsub("#", "")
            local r = tonumber(color:sub(1, 2), 16) / 255
            local g = tonumber(color:sub(3, 4), 16) / 255
            local b = tonumber(color:sub(5, 6), 16) / 255
            local a = tonumber(color:sub(7, 8), 16) and tonumber(color:sub(7, 8), 16) / 255 or 1
            return Color3.new(r, g, b), a
        end

        local ConfigHolder;
        function Library:UpdateConfigList() 
            if not ConfigHolder then 
                return 
            end
            
            local List = {}
            local ok, files = pcall(function() return listfiles(Library.Directory .. "/configs") end)

            if ok and type(files) == "table" then
                for _,file in files do
                    local Name = tostring(file):match("([^/\\]+)$") or tostring(file)
                    Name = Name:gsub("%.cfg$", "")
                    List[#List + 1] = Name
                end
            end

            ConfigHolder.RefreshOptions(List)
        end

        function Library:Keypicker(properties) 
            local Cfg = {
                Name = properties.Name or properties.name or "Color", 
                Flag = properties.Flag or properties.flag or properties.Name or properties.name or '' or "Colorpicker",
                Callback = properties.callback or properties.Callback or function() end,

                Color = properties.Color or color(1, 1, 1), -- Default to white color if not provided
                Alpha = properties.Alpha or properties.Transparency or 0,
                
                Mode = properties.Mode or "Keypicker"; -- Animation

                -- Other
                Open = false, 
                Items = {};
            }

            local DraggingSat = false 
            local DraggingHue = false 
            local DraggingAlpha = false 

            local h, s, v = Cfg.Color:ToHSV() 
            local a = Cfg.Alpha 

            Flags[Cfg.Flag] = {Color = Cfg.Color, Transparency = Cfg.Alpha}

            local Items = Cfg.Items; do 
                -- Component
                    Items.Button = Library:Create( "TextButton" , {
                        Active = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        Name = "\0";
                        LayoutOrder = -1;
                        Parent = self.Items.Components;
                        Size = dim2(0, 28, 0, 14);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(26, 28, 28)
                    });
                    
                    Items.ButtonColor = Library:Create( "Frame" , {
                        Parent = Items.Button;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(119, 180, 91)
                    });
                    
                    Library:Create( "UICorner" , {
                        Parent = Items.ButtonColor;
                        CornerRadius = dim(0, 4)
                    });
                    
                    Library:Create( "UICorner" , {
                        Parent = Items.Button;
                        CornerRadius = dim(0, 4)
                    });
                --
                
                -- Colorpicker
                    Items.Window = Library:Create( "TextButton" , {
                        Parent = Library.Other;
                        Text = "";
                        AutoButtonColor = false;
                        Active = false;
                        Name = "\0";
                        Position = dim2(0, 100, 0, 10);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 230, 0, 200);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Window, "inline", "BackgroundColor3")

                    Items.Fade = Library:Create( "Frame" , {
                        Parent = Items.Window;
                        BackgroundTransparency = 1;
                        ZIndex = 500;
                        Name = "\0";
                        Position = dim2(0, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Window, "inline", "BackgroundColor3")

                    Library:Create( "UICorner" , {
                        Parent = Items.Window
                    });                    

                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.Window;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.visible_backgrounds
                    });	Library:Themify(Items.Inline, "visible_backgrounds", "BackgroundColor3")
                    
                    Library:Create( "UICorner" , {
                        Parent = Items.Inline
                    });                    

                    Items.Fill = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 26);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Fill, "inline", "BackgroundColor3")
                    
                    Items.Pallete = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 1, 0, 2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -4, 1, -3);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(40, 40, 40)
                    });
                    
                    Items.Outline = Library:Create( "Frame" , {
                        Name = "\0";
                        Parent = Items.Pallete;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -38, 1, -43);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.Outline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Inline, "inline", "BackgroundColor3")
                    
                    Items.Inner = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 221, 255)
                    });
                    
                    Items.Val = Library:Create( "TextButton" , {
                        Name = "\0";
                        Text = "";
                        AutoButtonColor = false;
                        Parent = Items.Inner;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIGradient" , {
                        Parent = Items.Val;
                        Transparency = numseq{numkey(0, 0), numkey(1, 1)}
                    });
                    
                    Items.SatValPicker = Library:Create( "Frame" , {
                        Name = "\0";
                        Parent = Items.Inner;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 3, 0, 3);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    Items.inline = Library:Create( "Frame" , {
                        Parent = Items.SatValPicker;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.Saturation = Library:Create( "Frame" , {
                        Parent = Items.Inner;
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        ZIndex = 2;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIGradient" , {
                        Rotation = 270;
                        Transparency = numseq{numkey(0, 0), numkey(1, 1)};
                        Parent = Items.Saturation;
                        Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(0, 0, 0))}
                    });
                    
                    Items.HexTextbox = Library:Create( "Frame" , {
                        AnchorPoint = vec2(0, 1);
                        Parent = Items.Pallete;
                        Name = "\0";
                        Position = dim2(0, 1, 1, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -39, 0, 18);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.HexTextbox;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Inline, "inline", "BackgroundColor3")
                    
                    Items.Background = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.background
                    });	Library:Themify(Items.Background, "background", "BackgroundColor3")
                    
                    Items.AlphaInput = Library:Create( "TextBox" , {
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                        Parent = Items.Background;
                        TextColor3 = rgb(239, 239, 239);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "255, 255, 255, 0.5";
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        Active = false;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.HueTextbox = Library:Create( "Frame" , {
                        AnchorPoint = vec2(0, 1);
                        Parent = Items.Pallete;
                        Name = "\0";
                        Position = dim2(0, 1, 1, -22);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -39, 0, 18);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.HueTextbox;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Inline, "inline", "BackgroundColor3")
                    
                    Items.Background = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.background
                    });	Library:Themify(Items.Background, "background", "BackgroundColor3")
                    
                    Items.RGBInput = Library:Create( "TextBox" , {
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                        Parent = Items.Background;
                        TextColor3 = rgb(239, 239, 239);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "255, 255, 255, 0.5";
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundTransparency = 1;
                        Active = false;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.Alpha = Library:Create( "TextButton" , {
                        Active = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 1);
                        Parent = Items.Pallete;
                        Name = "\0";
                        Position = dim2(1, 2, 1, 0);
                        Size = dim2(0, 16, 1, 0);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.Alpha;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Inline, "inline", "BackgroundColor3")
                    
                    Items.Background = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIGradient" , {
                        Rotation = 90;
                        Parent = Items.Background;
                        Color = rgbseq{rgbkey(0, rgb(255, 255, 255)), rgbkey(1, rgb(9, 9, 9))}
                    });
                    
                    Items.AlphaPicker = Library:Create( "Frame" , {
                        Parent = Items.Background;
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 2, 0, 3);
                        Position = dim2(0, -1, 0, -1);
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.RGB = Library:Create( "TextButton" , {
                        Active = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 1);
                        Parent = Items.Pallete;
                        Name = "\0";
                        Position = dim2(1, -18, 1, 0);
                        Size = dim2(0, 16, 1, 0);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.RGB;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Inline, "inline", "BackgroundColor3")
                    
                    Items.hue_drag = Library:Create( "Frame" , {
                        Parent = Items.Inline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIGradient" , {
                        Rotation = 90;
                        Parent = Items.hue_drag;
                        Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))}
                    });
                    
                    Items.HuePicker = Library:Create( "Frame" , {
                        Parent = Items.hue_drag;
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 2, 0, 3);
                        Position = dim2(0, -1, 0, -1);
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIPadding" , {
                        PaddingTop = dim(0, 2);
                        PaddingBottom = dim(0, 3);
                        Parent = Items.Pallete;
                        PaddingRight = dim(0, 3);
                        PaddingLeft = dim(0, 2)
                    });
                -- 
            end;
            
            function Cfg.SetVisible(bool)
                Items.Fade.BackgroundTransparency = 0 
                Library:Tween(Items.Fade, {BackgroundTransparency = 1})

                Items.Window.Visible = bool
                Items.Window.Parent = bool and Library.Items or Library.Other
                Items.Window.Position = dim2(0, Items.Button.AbsolutePosition.X + 2, 0, Items.Button.AbsolutePosition.Y + 74)
            end
            
            function Cfg.Set(color, alpha)
                if type(color) == "boolean" then 
                    return
                end 

                if color then 
                    h, s, v = color:ToHSV()
                end
                
                if alpha then 
                    a = alpha
                end 
                
                local Color = hsv(h, s, v)

                Items.SatValPicker.Position = dim2(s, 0, 1 - v, 0)
                Items.AlphaPicker.Position = dim2(0, -1, a, -1)
                Items.HuePicker.Position = dim2(0, -1, h, -1)
                
                Items.ButtonColor.BackgroundColor3 = hsv(h,s,v)
                Items.Inner.BackgroundColor3 = hsv(h,1,1)

                Flags[Cfg.Flag] = {
                    Color = Color;
                    color = Color;
                    Transparency = a;
                    transparency = a;
                }
                
                local Color = Items.ButtonColor.BackgroundColor3 -- Overwriting to format<<
                Items.RGBInput.Text = string.format("%s, %s, %s, ", Library:Round(Color.R * 255), Library:Round(Color.G * 255), Library:Round(Color.B * 255))
                Items.RGBInput.Text ..= Library:Round(1 - a, 0.01)
                
                Items.AlphaInput.Text = Library:ConvertHex(Color, 1 - a)

                Cfg.Callback(Color, a)
            end


            function Cfg.UpdateColor(input)
                local pos
                if input and (input.Position ~= nil) then
                    pos = input.Position
                else
                    local Mouse = InputService:GetMouseLocation()
                    pos = vec2(Mouse.X, Mouse.Y - gui_offset)
                end

                if DraggingSat then	
                    s = ((pos - Items.Val.AbsolutePosition).X / Items.Val.AbsoluteSize.X)
                    v = 1 - ((pos - Items.Val.AbsolutePosition).Y / Items.Val.AbsoluteSize.Y)
                elseif DraggingHue then
                    h = ((pos - Items.RGB.AbsolutePosition).Y / Items.RGB.AbsoluteSize.Y)
                elseif DraggingAlpha then
                    a = ((pos - Items.Alpha.AbsolutePosition).Y / Items.Alpha.AbsoluteSize.Y)
                end

                Cfg.Set()
            end

            Items.Button.MouseButton1Click:Connect(function()
                Cfg.Open = not Cfg.Open
                Cfg.SetVisible(Cfg.Open)            
            end)
            if Items.Button.TouchTap then
                Items.Button.TouchTap:Connect(function()
                    Cfg.Open = not Cfg.Open
                    Cfg.SetVisible(Cfg.Open)
                end)
            end

            InputService.InputChanged:Connect(function(input)
                if (DraggingSat or DraggingHue or DraggingAlpha) and 
                    (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    Cfg.UpdateColor(input)
                end
            end)

            Library:Connection(InputService.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    DraggingSat = false
                    DraggingHue = false
                    DraggingAlpha = false

                    if not Library:Hovering({Items.Button, Items.Window}) then
                        Cfg.SetVisible(false)
                        Cfg.Open = false
                    end 
                end
            end)    

            Library:Connection(InputService.InputBegan, function(input, game_event)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    if not Library:Hovering({Items.Button, Items.Window}) then
                        Cfg.SetVisible(false)
                        Cfg.Open = false
                    end 
                end 
            end)

            local function assign_input_handlers(UIElement, drag_var_name)
                if UIElement.MouseButton1Down then
                    UIElement.MouseButton1Down:Connect(function()
                        _G[drag_var_name] = false 
                        _G[drag_var_name] = true
                    end)
                end
                if UIElement.TouchTap then
                    UIElement.TouchTap:Connect(function()
                        _G[drag_var_name] = false
                        _G[drag_var_name] = true
                    end)
                end
                if UIElement.TouchLongPress then
                    UIElement.TouchLongPress:Connect(function()
                        _G[drag_var_name] = false
                        _G[drag_var_name] = true
                    end)
                end
            end

            assign_input_handlers(Items.Alpha, "DraggingAlpha")
            assign_input_handlers(Items.RGB, "DraggingHue")
            assign_input_handlers(Items.Val, "DraggingSat")


            Items.RGBInput.FocusLost:Connect(function()
                local text = Items.RGBInput.Text
                local r, g, b, a = Library:Convert(text)
                
                if r and g and b and a then 
                    Cfg.Set(rgb(r, g, b), 1 - a)
                end 
            end)

            Items.AlphaInput.FocusLost:Connect(function()
                local Color, Alpha = Library:ConvertFromHex(Items.AlphaInput.Text)
                Cfg.Set(Color, 1 - Alpha)
            end)

            Cfg.Set(Cfg.Color, Cfg.Alpha)
            ConfigFlags[Cfg.Flag] = Cfg.Set

            return setmetatable(Cfg, Library)
        end 

        function Library:GetConfig()
            local g = {}
            
            for Idx, Value in Flags do
                if type(Value) == "table" and Value.key then
                    g[Idx] = {active = Value.Active, mode = Value.Mode, key = tostring(Value.Key)}
                elseif type(Value) == "table" and Value["Transparency"] and Value["Color"] then
                    g[Idx] = {Transparency = Value["Transparency"], Color = Value["Color"]:ToHex()}
                else
                    g[Idx] = Value
                end
            end 

            return HttpService:JSONEncode(g)
        end

        function Library:LoadConfig(JSON) 
            local g = HttpService:JSONDecode(JSON)
            
            for Idx, Value in g do                
                if Idx == "config_name_list" then 
                    continue 
                end

                local Function = ConfigFlags[Idx]

                if Function then 
                    if type(Value) == "table" and Value["Transparency"] and Value["Color"] then
                        Function(hex(Value["Color"]), Value["Transparency"])
                    elseif type(Value) == "table" and Value["Active"] then 
                        Function(Value)
                    else
                        Function(Value)
                    end
                end 
            end 
        end 
        
        function Library:Round(num, float) 
            local Multiplier = 1 / (float or 1)
            local rounded = math.floor(num * Multiplier + 0.5) / Multiplier
            return tonumber(string.format("%.10g", rounded)) or rounded
        end

        function Library:Themify(instance, theme, property)
            table.insert(themes.utility[theme][property], instance)
        end

        function Library:SaveGradient(instance, theme) -- instance, tabfill or background, color
            table.insert(themes.gradients[theme], instance)
        end

        --[[
            gradients = {
            Selected = {};
            Deselected = {};
        },
        gradient_preset = {
            Selected = rgbseq{rgbkey(0, themes.preset.inline), rgbkey(1, themes.preset.gradient)};
            Deselected = rgbseq{rgbkey(0, themes.preset.gradient), rgbkey(1, themes.preset.background)};
        },
        ]]

        function Library:RefreshTheme(theme, color)
            for property,instances in themes.utility[theme] do 
                for _,object in instances do
                    if object[property] == themes.preset[theme] then 
                        object[property] = color 
                    end
                end 
            end

            themes.preset[theme] = color 
        end 

        function Library:Connection(signal, callback)
            local connection = signal:Connect(callback)
            
            table.insert(Library.Connections, connection)

            return connection 
        end

        function Library:CloseElement() 
            if not (Library.OpenElement and Library.OpenElement.SetVisible) then 
                return 
            end 

            Library.OpenElement.SetVisible(false)
            Library.OpenElement.Open = false
		end

        function Library:Create(instance, options)
            local ins = Instance.new(instance) 

            for prop, value in options do
                ins[prop] = value
            end

            if ins == "TextButton" then 
                ins["AutoButtonColor"] = false 
                ins["Text"] = ""
            end 
            
            return ins 
        end

        function Library:Unload() 
            if Library.Items then 
                Library.Items:Destroy()
            end

            if Library.Other then 
                Library.Other:Destroy()
            end
            
            for _,connection in Library.Connections do 
                connection:Disconnect() 
                connection = nil 
            end

            getgenv().Library = nil 
        end
    --
    
    -- Library element functions
        function Library:Window(properties)
            local Cfg = {
                Prefix = properties.Prefix or "inferno.";
                Suffix = properties.Suffix or "wtf";
                Size = properties.Size or dim2(0, 620, 0, 471);
                TabInfo;
                Items = {};
            }

            local function makeDraggable(frame)
                local dragging = false
                local dragStart, startPos

                frame.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        dragging = true
                        dragStart = input.Position
                        startPos = frame.Position
                        input.Changed:Connect(function()
                            if input.UserInputState == Enum.UserInputState.End then
                                dragging = false
                            end
                        end)
                    end
                end)

                frame.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        dragging = false
                    end
                end)

                local UIS = game:GetService("UserInputService")
                UIS.InputChanged:Connect(function(input)
                    if not dragging then return end
                    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
                    local delta = input.Position - dragStart
                    frame.Position = UDim2.new(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
                end)
            end

            Cfg._makeWindowDraggable = makeDraggable



            Library.Items = Library:Create("ScreenGui", {
                Parent = HiddenParent;
                Name = "\0";
                Enabled = true;
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                IgnoreGuiInset = true;
                ResetOnSpawn = false; -- helpful for mobile
            })

            Library.Other = Library:Create("ScreenGui", {
                Parent = HiddenParent;
                Name = "\0";
                Enabled = false;
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                IgnoreGuiInset = true;
                ResetOnSpawn = false;
            })

            local Items = Cfg.Items; do
                Items.Window = Library:Create("Frame", {
                    Parent = Library.Items;
                    Name = "\0";
                    AnchorPoint = vec2(0.5, 0.5);
                    Position = dim2(0.5, 0, 0.5, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = Cfg.Size;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(0, 0, 0)
                }); Library:Themify(Items.Window, "window_outline", "BackgroundColor3");

                -- Keep the main panel centered when the viewport changes (including rotation).
                Library:Connection(Camera:GetPropertyChangedSignal("ViewportSize"), function()
                    Items.Window.Position = dim2(0.5, 0, 0.5, 0)
                end)

                -- Scale the complete existing interface to fit phone screens.
                if InputService.TouchEnabled then
                    local viewport = Camera.ViewportSize
                    local availableWidth = math.max(240, viewport.X - 24)
                    local availableHeight = math.max(220, viewport.Y - 110)
                    local fitScale = math.min(
                        availableWidth / math.max(Cfg.Size.X.Offset, 1),
                        availableHeight / math.max(Cfg.Size.Y.Offset, 1)
                    )
                    local mobileScale = math.clamp(fitScale, 0.45, 0.78)

                    Items.MobileScale = Library:Create("UIScale", {
                        Parent = Items.Window;
                        Scale = mobileScale;
                    })

                    Library:Connection(Camera:GetPropertyChangedSignal("ViewportSize"), function()
                        local newViewport = Camera.ViewportSize
                        local width = math.max(240, newViewport.X - 24)
                        local height = math.max(220, newViewport.Y - 110)
                        local scale = math.min(
                            width / math.max(Cfg.Size.X.Offset, 1),
                            height / math.max(Cfg.Size.Y.Offset, 1)
                        )
                        Items.MobileScale.Scale = math.clamp(scale, 0.45, 0.78)
                    end)
                end

                Items.Outline = Library:Create("Frame", {
                    Parent = Items.Window;
                    Name = "\0";
                    Size = dim2(1, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    ZIndex = 2;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(0, 0, 0)
                }); Library:Themify(Items.Outline, "window_outline", "BackgroundColor3")

                Items.Inline = Library:Create("Frame", {
                    Parent = Items.Outline;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.inline
                }); Library:Themify(Items.Inline, "inline", "BackgroundColor3")

                Items.TabHolderFrame = Library:Create("Frame", {
                    Parent = Items.Inline;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 139, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 17, 13)
                });

                Items.Filler = Library:Create("Frame", {
                    Parent = Items.TabHolderFrame;
                    Name = "\0";
                    Position = dim2(1, -1, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 1, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.inline
                }); Library:Themify(Items.Filler, "inline", "BackgroundColor3")

                Items.TabHolder = Library:Create("Frame", {
                    Parent = Items.TabHolderFrame;
                    BackgroundTransparency = 1;
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                Library:Create("UIListLayout", {
                    Parent = Items.TabHolder;
                    Padding = dim(0, 6);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });

                Library:Create("UIPadding", {
                    Parent = Items.TabHolder;
                    PaddingTop = dim(0, 6)
                });

                Items.PageHolder = Library:Create("Frame", {
                    Parent = Items.Inline;
                    Name = "\0";
                    Position = dim2(0, 140, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -141, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.background
                }); Library:Themify(Items.PageHolder, "background", "BackgroundColor3")

                Items.TitleHolder = Library:Create("Frame", {
                    Parent = Items.PageHolder;
                    BackgroundTransparency = 1;
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 43);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                Items.Filler = Library:Create("Frame", {
                    Parent = Items.TitleHolder;
                    Name = "\0";
                    Position = dim2(0, 0, 1, -1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.inline
                }); Library:Themify(Items.Filler, "inline", "BackgroundColor3")

                Items.SectionTitle = Library:Create("TextLabel", {
                    RichText = true;
                    Parent = Items.TitleHolder;
                    TextColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = '<font color = "rgb(255,255,255)">' .. Cfg.Prefix .. '</font>' .. Cfg.Suffix .. '';
                    Name = "\0";
                    AutomaticSize = Enum.AutomaticSize.XY;
                    AnchorPoint = vec2(0, 0.5);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0.5, 0);
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal);
                    ZIndex = 2;
                    TextSize = 20;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); Library:Themify(Items.SectionTitle, "accent", "TextColor3")

                Library:Create("UIPadding", {
                    Parent = Items.SectionTitle;
                    PaddingRight = dim(0, 8);
                    PaddingLeft = dim(0, 13)
                });

                Items.Pages = Library:Create("Frame", {
                    Parent = Items.PageHolder;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 43);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, -43);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                Items.Fade = Library:Create("Frame", {
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Parent = Items.Pages;
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.background;
                    ZIndex = 2;
                }); Library:Themify(Items.Fade, "background", "BackgroundColor3")

                Items.Glow = Library:Create("ImageLabel", {
                    ImageColor3 = rgb(255, 0, 0);
                    ScaleType = Enum.ScaleType.Slice;
                    ImageTransparency = 0.6499999761581421;
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = Items.Window;
                    Name = "\0";
                    Size = dim2(1, 40, 1, 40);
                    Image = "rbxassetid://18245826428";
                    BackgroundTransparency = 1;
                    Position = dim2(0, -20, 0, -20);
                    BackgroundColor3 = rgb(255, 255, 255);
                    BorderSizePixel = 0;
                    SliceCenter = rect(vec2(21, 21), vec2(79, 79))
                }); Library:Themify(Items.Glow, "glow", "ImageColor3")
            end

            do
                local UIS = game:GetService("UserInputService")
                local Camera = workspace.CurrentCamera
                local Dragging, DragInput, DragStart, StartPos
                local function update(input)
                    local delta
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
                        if UIS.TouchEnabled and input.Position then
                            delta = input.Position - DragStart
                        elseif not UIS.TouchEnabled then
                            delta = input.Position - DragStart
                        else
                            return
                        end
                        -- Preserve the original scale components. The window is centered
                        -- with 0.5 scale; replacing them with 0 caused it to jump top-left
                        -- the first time it was dragged after reopening.
                        Items.Window.Position = UDim2.new(
                            StartPos.X.Scale,
                            StartPos.X.Offset + delta.X,
                            StartPos.Y.Scale,
                            StartPos.Y.Offset + delta.Y
                        )
                    end
                end

                Items.Window.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        Dragging = true
                        DragStart = input.Position
                        StartPos = Items.Window.Position
                        DragInput = input
                        input.Changed:Connect(function()
                            if input.UserInputState == Enum.UserInputState.End then
                                Dragging = false
                            end
                        end)
                    end
                end)

                Items.Window.InputChanged:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                        DragInput = input
                    end
                end)

                UIS.InputChanged:Connect(function(input)
                    if Dragging and input == DragInput then
                        update(input)
                    end
                end)

                -- Optionally also enable resizify (not altered)
                Library:Resizify(Items.Window)
            end
            -- END: Enhanced drag/move for Desktop & Mobile

            function Cfg.ToggleMenu(bool) 
                if Cfg.Tweening then 
                    return 
                end 

                Cfg.Tweening = true

                if bool then
                    Items.Window.AnchorPoint = vec2(0.5, 0.5)
                    Items.Window.Position = dim2(0.5, 0, 0.5, 0)
                end

                Items.Window.Visible = true

                -- Decorations are not faded piece by piece: they hide first and return once the menu is back.
                if not bool and Library.XmasSetShown then
                    Library.XmasSetShown(false)
                end

                local Children = Items.Window:GetDescendants()
                table.insert(Children, Items.Window)

                local Tween;
                for _,obj in Children do
                    if obj.Name == "XmasDecor" or obj:FindFirstAncestor("XmasDecor") then
                        continue
                    end

                    local Index = Library:GetTransparency(obj)

                    if not Index then 
                        continue 
                    end

                    if type(Index) == "table" then
                        for _,prop in Index do
                            Tween = Library:Fade(obj, prop, bool)
                        end
                    else
                        Tween = Library:Fade(obj, Index, bool)
                    end
                end

                Library:Connection(Tween.Completed, function()
                    task.wait()
                    Cfg.Tweening = false
                    Items.Window.Visible = bool

                    if bool and Library.XmasSetShown then
                        Library.XmasSetShown(true)
                    end

                    if Items.HideMenuButton then
                        Items.HideMenuButton.Visible = bool
                        Items.HideMenuGlow.Visible = bool
                    end
                    if Items.ShowMenuButton then
                        Items.ShowMenuButton.Visible = not bool
                        Items.ShowMenuGlow.Visible = not bool
                    end
                end)
            end

            -- Menu controls stay in the bottom-left corner on desktop and mobile.
            do
                local mobile = InputService.TouchEnabled
                local buttonWidth = mobile and 96 or 104
                local buttonHeight = 32
                local controlPosition = dim2(0, 16, 1, -16)

                local function createMenuControl(text)
                    local glow = Library:Create("ImageLabel", {
                        Name = "MenuControlGlow";
                        Parent = Library.Items;
                        AnchorPoint = vec2(0.5, 0.5);
                        Position = dim2(0, 16 + buttonWidth / 2, 1, -16 - buttonHeight / 2);
                        Size = dim2(0, buttonWidth + 36, 0, buttonHeight + 36);
                        Image = "rbxassetid://18245826428";
                        ImageColor3 = themes.preset.glow;
                        ImageTransparency = 0.65;
                        ScaleType = Enum.ScaleType.Slice;
                        SliceCenter = rect(vec2(21, 21), vec2(79, 79));
                        BackgroundTransparency = 1;
                        BorderSizePixel = 0;
                        ZIndex = 998;
                    })
                    Library:Themify(glow, "glow", "ImageColor3")

                    local button = Library:Create("TextButton", {
                        Name = "MenuVisibilityControl";
                        Parent = Library.Items;
                        AnchorPoint = vec2(0, 1);
                        Position = controlPosition;
                        Size = dim2(0, buttonWidth, 0, buttonHeight);
                        BackgroundColor3 = themes.preset.window_outline;
                        BorderSizePixel = 0;
                        AutoButtonColor = false;
                        Text = "";
                        ZIndex = 1000;
                        Visible = true;
                    })

                    Library:Create("Frame", {
                        Name = "ControlInline";
                        Parent = button;
                        Position = dim2(0, 1, 0, 1);
                        Size = dim2(1, -2, 1, -2);
                        BackgroundColor3 = themes.preset.inline;
                        BorderSizePixel = 0;
                        ZIndex = 1001;
                    })

                    local face = Library:Create("Frame", {
                        Name = "ControlFace";
                        Parent = button.ControlInline;
                        Position = dim2(0, 1, 0, 1);
                        Size = dim2(1, -2, 1, -2);
                        BackgroundColor3 = themes.preset.background;
                        BorderSizePixel = 0;
                        ZIndex = 1002;
                    })

                    Library:Create("TextLabel", {
                        Name = "ControlText";
                        Parent = face;
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 1, 0);
                        Text = text;
                        TextColor3 = themes.preset.text_color;
                        TextSize = mobile and 12 or 13;
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                        TextXAlignment = Enum.TextXAlignment.Center;
                        TextYAlignment = Enum.TextYAlignment.Center;
                        ZIndex = 1003;
                    })

                    Library:Create("UIStroke", {
                        Parent = button;
                        Color = themes.preset.accent;
                        Thickness = 1;
                        Transparency = 0.2;
                    })

                    return button, glow
                end

                Items.HideMenuButton, Items.HideMenuGlow = createMenuControl("Hide Menu")
                Items.ShowMenuButton, Items.ShowMenuGlow = createMenuControl("Show Menu")
                Items.ShowMenuButton.Visible = false
                Items.ShowMenuGlow.Visible = false

                Items.HideMenuButton.Activated:Connect(function()
                    if not Cfg.Tweening then
                        Cfg.ToggleMenu(false)
                    end
                end)

                Items.ShowMenuButton.Activated:Connect(function()
                    if not Cfg.Tweening then
                        Cfg.ToggleMenu(true)
                    end
                end)
            end

            function Cfg.ChangeMenuTitle(text)
                Items.SectionTitle.Text = text
            end

            function Cfg.ToggleKeybindList(bool)
                if Items.Keybind_List then Items.Keybind_List.Visible = bool end
            end
            

            Library:ChristmasDecorate(Cfg)

            return setmetatable(Cfg, Library)
        end 

        function Library:Tab(properties)
            local Cfg = {
                Name = properties.Name or properties.name or properties.Name or "visuals"; 
                Icon = properties.Icon or properties.icon or "rbxassetid://112730572155522";
                Items = {};
            }

            local Items = Cfg.Items; do 
                -- Tab buttons 
                    Items.Button = Library:Create( "TextButton" , {
                        Active = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        Parent = self.Items.TabHolder;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(1, 0, 0, 30);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.Holder = Library:Create( "Frame" , {
                        Parent = Items.Button;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 6, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -13, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.visible_backgrounds
                    });	Library:Themify(Items.Holder, "visible_backgrounds", "BackgroundColor3")
                    
                    Items.Icon = Library:Create( "ImageLabel" , {
                        ImageColor3 = themes.preset.deselected;
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = Items.Holder;
                        Name = "\0";
                        AnchorPoint = vec2(0, 0.5);
                        Image = Cfg.Icon;
                        BackgroundTransparency = 1;
                        Position = dim2(0, 8, 0.5, 0);
                        Size = dim2(0, 14, 0, 14);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });	Library:Themify(Items.Icon, "deselected", "ImageColor3"); Library:Themify(Items.Icon, "accent", "ImageColor3")
                    
                    Items.SectionTitle = Library:Create( "TextLabel" , {
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal);
                        TextColor3 = themes.preset.deselected;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = Cfg.Name;
                        Parent = Items.Holder;
                        Name = "\0";
                        AnchorPoint = vec2(0, 0.5);
                        AutomaticSize = Enum.AutomaticSize.XY;
                        BackgroundTransparency = 1;
                        Position = dim2(0, 22, 0.5, 0);
                        BorderSizePixel = 0;
                        ZIndex = 2;
                        TextSize = 14;
                        BackgroundColor3 = rgb(10, 17, 13)
                    });	Library:Themify(Items.SectionTitle, "text_color", "TextColor3") Library:Themify(Items.SectionTitle, "deselected", "TextColor3") 
                    Items.SectionTitle.TextColor3 = themes.preset.deselected;
                    Library:Create( "UIPadding" , {
                        Parent = Items.SectionTitle;
                        PaddingRight = dim(0, 8);
                        PaddingLeft = dim(0, 8)
                    });
                    
                    Items.Indicator = Library:Create( "ImageLabel" , {
                        ImageColor3 = themes.preset.accent;
                        ImageTransparency = 1;
                        BackgroundTransparency = 1;
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = Items.Button;
                        AnchorPoint = vec2(0, 0.5);
                        Image = "rbxassetid://126397903791071";
                        Name = "\0";
                        Position = dim2(0, 0, 0.5, 0);
                        Size = dim2(0, 2, 0, 19);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });	Library:Themify(Items.Indicator, "accent", "ImageColor3")                
                -- 

                -- Page directory 
                    Items.Pages = Library:Create( "Frame" , {
                        Parent = Library.Other; -- self.Items.Pages;
                        Visible = false;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalFlex = Enum.UIFlexAlignment.Fill;
                        Parent = Items.Pages;
                        Padding = dim(0, 6);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                        VerticalFlex = Enum.UIFlexAlignment.Fill
                    });
                    
                    Library:Create( "UIPadding" , {
                        PaddingTop = dim(0, 6);
                        PaddingBottom = dim(0, 6);
                        Parent = Items.Pages;
                        PaddingRight = dim(0, 6);
                        PaddingLeft = dim(0, 6)
                    });
                    
                    Items.Left = Library:Create( "ScrollingFrame" , {
                        ScrollBarImageColor3 = rgb(0, 0, 0);
                        Active = true;
                        AutomaticCanvasSize = Enum.AutomaticSize.Y;
                        ScrollBarThickness = 0;
                        Parent = Items.Pages;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(0, 100, 0, 100);
                        BackgroundColor3 = rgb(255, 255, 255);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        CanvasSize = dim2(0, 0, 0, 0)
                    });
                    
                    Library:Create( "UIListLayout" , {
                        Parent = Items.Left;
                        Padding = dim(0, 6);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                        HorizontalFlex = Enum.UIFlexAlignment.Fill
                    });
                    
                    Items.Right = Library:Create( "ScrollingFrame" , {
                        ScrollBarImageColor3 = rgb(0, 0, 0);
                        Active = true;
                        AutomaticCanvasSize = Enum.AutomaticSize.Y;
                        ScrollBarThickness = 0;
                        Parent = Items.Pages;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(0, 100, 0, 100);
                        BackgroundColor3 = rgb(255, 255, 255);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        CanvasSize = dim2(0, 0, 0, 0)
                    });
                    
                    Library:Create( "UIListLayout" , {
                        Parent = Items.Right;
                        Padding = dim(0, 6);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                        HorizontalFlex = Enum.UIFlexAlignment.Fill
                    });                
                -- 
            end 

            function Cfg.OpenTab() 
                local Tab = self.TabInfo
                
                if Tab then
                    Library:Tween(Tab.Indicator, {ImageTransparency = 1})
                    Library:Tween(Tab.Holder, {BackgroundTransparency = 1})
                    Library:Tween(Tab.Icon, {ImageColor3 = themes.preset.deselected})
                    Library:Tween(Tab.SectionTitle, {TextColor3 = themes.preset.deselected})

                    Tab.Pages.Visible = false
                    Tab.Pages.Parent = Library.Other
                end

                    self.Items.Fade.BackgroundTransparency = 0 
                    Library:Tween(self.Items.Fade, {BackgroundTransparency = 1})

                Library:Tween(Items.Indicator, {ImageTransparency = 0})
                Library:Tween(Items.Holder, {BackgroundTransparency = 0})
                Library:Tween(Items.Icon, {ImageColor3 = themes.preset.accent})
                Library:Tween(Items.SectionTitle, {TextColor3 = themes.preset.text_color})

                Items.Pages.Parent = self.Items.Pages;
                Items.Pages.Visible = true
                
                self.TabInfo = Cfg.Items
            end

            Items.Button.MouseButton1Down:Connect(function()
                Cfg.OpenTab()
            end)

            if not self.TabInfo then
                Cfg.OpenTab()
            end

            return setmetatable(Cfg, Library)
        end

        function Library:Section(properties)
            local Cfg = {
                Name = properties.Name or properties.name or "Section"; 
                Side = properties.side or properties.Side or "Left";

                -- Fill settings 
                -- Size = properties.size or properties.Size or nil;
                
                -- Other
                Items = {};
            };
            if Cfg.Side == 'left' then
                Cfg.Side = "Left";
            elseif Cfg.Side == 'right' then
                Cfg.Side = "Right";
            end
            
            local Items = Cfg.Items; do
                Items.Section = Library:Create( "Frame" , {
                    Parent = self.Items[ Cfg.Side ];
                    Name = "\0";
                    Size = dim2(0, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = themes.preset.inline
                });	Library:Themify(Items.Section, "inline", "BackgroundColor3")
                
                Items.Inline = Library:Create( "Frame" , {
                    Parent = Items.Section;
                    Size = dim2(1, -2, 1, -2);
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = themes.preset.visible_backgrounds
                });	Library:Themify(Items.Inline, "visible_backgrounds", "BackgroundColor3")
                
                Items.SectionTitle = Library:Create( "TextLabel" , {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = rgb(145, 145, 145);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = Cfg.Name;
                    Parent = Items.Inline;
                    Name = "\0";
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 6);
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Library:Create( "UIPadding" , {
                    Parent = Items.SectionTitle;
                    PaddingRight = dim(0, 8);
                    PaddingLeft = dim(0, 6)
                });
                
                Items.Fill = Library:Create( "Frame" , {
                    Parent = Items.Inline;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 26);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.inline
                });	Library:Themify(Items.Fill, "inline", "BackgroundColor3")
                
                Items.Elements = Library:Create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = Items.Inline;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 7, 0, 36);
                    Size = dim2(1, -14, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Library:Create( "UIListLayout" , {
                    Parent = Items.Elements;
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                Library:Create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = Items.Elements
                });
                
                Library:Create( "UIPadding" , {
                    PaddingBottom = dim(0, 2);
                    Parent = Items.Section
                });                
            end;

            return setmetatable(Cfg, Library)
        end  

        function Library:Toggle(properties) 
            local Cfg = {
                Name = properties.Name or properties.name or "Toggle";
                Flag = properties.Flag or properties.flag or properties.Name or properties.name or '' or "Toggle";
                Enabled = properties.Default or properties.default or false;
                Callback = properties.callback or properties.Callback or function() end;

                -- Sub / Group Section
                Folding = properties.Folding or false;
                Collapsable = properties.Collapsing or true;

                Items = {};
            }

            local Items = Cfg.Items; do 
                Items.Toggle = Library:Create( "TextButton" , {
                    Active = false;
                    TextTransparency = 1;
                    Text = "";
                    Parent = self.Items.Elements;
                    AutoButtonColor = false;
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    Selectable = false;
                    BorderSizePixel = 0;
                    BorderColor3 = rgb(0, 0, 0);
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Items.Title = Library:Create( "TextLabel" , {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.text_color;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = Cfg.Name;
                    Parent = Items.Toggle;
                    Name = "\0";
                    RichText = true;
                    BackgroundTransparency = 1;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });	Library:Themify(Items.Title, "text_color", "BackgroundColor3")
                
                Items.Components = Library:Create( "Frame" , {
                    Parent = Items.Toggle;
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Library:Create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = Items.Components;
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                Items.ToggleComponent = Library:Create( "Frame" , {
                    Name = "\0";
                    Parent = Items.Components;
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 29, 0, 14);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(26, 28, 28)
                });
                
                Library:Create( "UICorner" , {
                    Parent = Items.ToggleComponent
                });
                
                Items.Inline = Library:Create( "Frame" , {
                    Parent = Items.ToggleComponent;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(24, 24, 27)
                });
                
                Library:Create( "UICorner" , {
                    Parent = Items.Inline
                });
                
                Library:Create( "UIGradient" , {
                    Color = rgbseq{rgbkey(0, rgb(213, 213, 213)), rgbkey(1, rgb(213, 213, 213))};
                    Parent = Items.Inline
                });
                
                Items.Circle = Library:Create( "Frame" , {
                    AnchorPoint = vec2(0, 0.5);
                    Parent = Items.Inline;
                    Name = "\0";
                    Position = dim2(0, 2, 0.5, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 8, 0, 8);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(68, 68, 69)
                });
                
                Library:Create( "UICorner" , {
                    Parent = Items.Circle;
                    CornerRadius = dim(0, 999)
                });                
            end;
            
            function Cfg.Set(bool)
                Flags[Cfg.Flag] = bool

                Cfg.Enabled = bool and true or false
                Cfg.Callback(bool or false)

                Library:Tween(Items.ToggleComponent, {BackgroundColor3 = bool and themes.preset.accent or themes.preset.inline})
                Library:Tween(Items.Inline, {BackgroundColor3 = bool and themes.preset.accent or themes.preset.background})
                Library:Tween(Items.Circle, {BackgroundColor3 = bool and rgb(255, 255, 255) or themes.preset.deselected, Position = bool and dim2(1, -10, 0.5, 0) or dim2(0, 2, 0.5, 0)})                
            end
            
            Items.Toggle.MouseButton1Click:Connect(function()
                Cfg.Enabled = not Cfg.Enabled
                Cfg.Set(Cfg.Enabled)
            end)

            Cfg.Set(Cfg.Enabled)

            ConfigFlags[Cfg.Flag] = Cfg.Set

            return setmetatable(Cfg, Library)
        end 

        function Library:Slider(properties)
            local Cfg = {
                Name = properties.Name or properties.name or '',
                Suffix = properties.Suffix or properties.suffix or "",
                Flag = properties.Flag or properties.flag or properties.Name or properties.name or '',
                Callback = properties.callback or properties.Callback or function() end,

                -- Value Settings
                Min = properties.Min or properties.min or 0,
                Max = properties.Max or properties.max or 100,
                Intervals = properties.Decimal or properties.decimal or 1,
                Value = properties.Default or properties.default or 10,

                -- Other
                Dragging = false,
                Items = {}
            }

            local Items = Cfg.Items; do
                Items.Slider = Library:Create("Frame", {
                    Parent = self.Items.Elements;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                Items.Title = Library:Create("TextLabel", {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.text_color;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = Cfg.Name;
                    Parent = Items.Slider;
                    Name = "\0";
                    RichText = true;
                    BackgroundTransparency = 1;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); Library:Themify(Items.Title, "text_color", "BackgroundColor3")

                Items.Components = Library:Create("Frame", {
                    Parent = Items.Slider;
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 14);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                Library:Create("UIListLayout", {
                    Parent = Items.Components;
                    SortOrder = Enum.SortOrder.LayoutOrder;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right
                });

                Items.Value = Library:Create("TextLabel", {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.deselected;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = tostring(Cfg.Value);
                    Parent = Items.Components;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); Library:Themify(Items.Value, "deselected", "BackgroundColor3")

                Items.Outline = Library:Create("TextButton", {
                    Active = false;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    Parent = Items.Slider;
                    Name = "\0";
                    Position = dim2(0, 0, 0, 21);
                    Size = dim2(1, 0, 0, 7);
                    Selectable = false;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 17, 13)
                });

                Items.Fill = Library:Create("Frame", {
                    Name = "\0";
                    Parent = Items.Outline;
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2((Cfg.Value - Cfg.Min)/(Cfg.Max - Cfg.Min), 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                }); Library:Themify(Items.Fill, "accent", "BackgroundColor3")

                Items.Circle = Library:Create("Frame", {
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = Items.Fill;
                    Name = "\0";
                    Position = dim2(1, 0, 0.5, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 11, 0, 11);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                }); Library:Themify(Items.Circle, "accent", "BackgroundColor3")

                Library:Create("UICorner", {
                    Parent = Items.Circle;
                    CornerRadius = dim(0, 999)
                });
            end

            -- MOBILE & UI draggable support
            local UserInputService = game:GetService("UserInputService")
            local RunService = game:GetService("RunService")

            local function Clamp(val, min, max)
                if val < min then return min end
                if val > max then return max end
                return val
            end

            local function UpdateSliderFromXAbs(x)
                local absPos = Items.Outline.AbsolutePosition
                local absSize = Items.Outline.AbsoluteSize
                local rel = Clamp((x - absPos.X) / absSize.X, 0, 1)
                local steps = (Cfg.Max - Cfg.Min)/Cfg.Intervals
                local steppedValue = math.floor(rel * steps + 0.5) / steps
                local value = Cfg.Min + ((Cfg.Max - Cfg.Min) * steppedValue)
                Cfg.Set(value)
            end

            Items.Outline.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    Cfg.Dragging = true
                    if input.UserInputType == Enum.UserInputType.Touch then
                        UpdateSliderFromXAbs(input.Position.X)
                    else
                        local mouse = UserInputService:GetMouseLocation()
                        UpdateSliderFromXAbs(mouse.X)
                    end
                end
            end)

            Items.Outline.MouseButton1Down:Connect(function(x, y)
                Cfg.Dragging = true
                local mouse = UserInputService:GetMouseLocation()
                UpdateSliderFromXAbs(mouse.X)
            end)

            Items.Outline.TouchTap:Connect(function(input)
                Cfg.Dragging = true
                UpdateSliderFromXAbs(input.Position.X)
            end)

            UserInputService.InputChanged:Connect(function(input)
                if Cfg.Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    -- mobile and pc support
                    local posX
                    if input.UserInputType == Enum.UserInputType.Touch then
                        posX = input.Position.X
                    else
                        posX = UserInputService:GetMouseLocation().X
                    end
                    UpdateSliderFromXAbs(posX)
                end
            end)

            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    Cfg.Dragging = false
                end
            end)


            function Cfg.Set(value)
                Cfg.Value = Library:Round(value, Cfg.Intervals)

                Items.Fill.Size = dim2((Cfg.Value - Cfg.Min) / (Cfg.Max - Cfg.Min), 0, 1, 0)
                Items.Value.Text = tostring(Cfg.Value) .. Cfg.Suffix

                Flags[Cfg.Flag] = Cfg.Value
                Cfg.Callback(Flags[Cfg.Flag])
            end

            local function GetPointerInsideOutline(input)
                -- works for both mouse and touch
                local pos = input.Position
                local abs = Items.Outline.AbsolutePosition
                local size = Items.Outline.AbsoluteSize
                return pos.X >= abs.X and pos.X <= abs.X + size.X
            end
            
            Items.Outline.MouseButton1Down:Connect(function()
                Cfg.Dragging = true 
            end)

            -- Touch support: begin dragging when touching slider
            Items.Outline.TouchTap:Connect(function()
                Cfg.Dragging = true
            end)

            Library:Connection(InputService.InputChanged, function(input)
                if Cfg.Dragging and (
                    input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch
                ) then 
                    local Size = (input.Position.X - Items.Outline.AbsolutePosition.X) / Items.Outline.AbsoluteSize.X
                    local Value = ((Cfg.Max - Cfg.Min) * Size) + Cfg.Min
                    Cfg.Set(Value)
                end
            end)

            Library:Connection(InputService.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    Cfg.Dragging = false
                end 
            end)


            Cfg.Set(Cfg.Value)
            ConfigFlags[Cfg.Flag] = Cfg.Set

            return setmetatable(Cfg, Library)
        end 

        function Library:Dropdown(properties) 
            local Cfg = {
                Name = properties.Name or properties.name or '';
                Flag = properties.Flag or properties.flag or properties.Name or properties.name or '';
                Options = properties.Options or properties.options or properties.items or {""};
                Callback = properties.callback or properties.Callback or function() end;
                Multi = properties.Multi or properties.multi or false;
                Scrolling = properties.Scrolling or properties.scrolling or false;

                -- Ignore these 
                Open = false;
                OptionInstances = {};
                MultiItems = {};
                Items = {};
                Tweening = false;
                Ignore = properties.Ignore or false;
            }   

            Cfg.Default = properties.Default or properties.default or (Cfg.Multi and {Cfg.Items[1]}) or Cfg.Items[1] or "None"
            Flags[Cfg.Flag] = Cfg.Default
            
            local Items = Cfg.Items; do 
                -- Element
                    Items.Dropdown = Library:Create( "Frame" , {
                        Parent = self.Items.Elements;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.Title = Library:Create( "TextLabel" , {
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                        TextColor3 = themes.preset.text_color;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = Cfg.Name;
                        Parent = Items.Dropdown;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        RichText = true;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        BorderSizePixel = 0;
                        ZIndex = 2;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });	Library:Themify(Items.Title, "text_color", "BackgroundColor3")
                    
                    Items.Outline = Library:Create( "TextButton" , {
                        Active = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        Parent = Items.Dropdown;
                        Name = "\0";
                        Position = dim2(0, 0, 0, 21);
                        Size = dim2(1, 0, 0, 20);
                        Selectable = false;
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.Outline, "inline", "BackgroundColor3")
                    
                    Items.Inline = Library:Create( "Frame" , {
                        Parent = Items.Outline;
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(31, 31, 31)
                    });
                    
                    Items.Arrow = Library:Create( "ImageLabel" , {
                        ImageColor3 = rgb(219, 222, 221);
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = Items.Inline;
                        Name = "\0";
                        AnchorPoint = vec2(0, 0.5);
                        Image = "rbxassetid://70449495580650";
                        BackgroundTransparency = 1;
                        Position = dim2(1, -15, 0.5, 0);
                        Size = dim2(0, 11, 0, 9);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Items.InnerText = Library:Create( "TextLabel" , {
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                        TextColor3 = themes.preset.text_color;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = Items.Inline;
                        Name = "\0";
                        AnchorPoint = vec2(0, 0.5);
                        AutomaticSize = Enum.AutomaticSize.XY;
                        BackgroundTransparency = 1;
                        Position = dim2(0, 4, 0.5, 1);
                        BorderSizePixel = 0;
                        ZIndex = 2;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });	Library:Themify(Items.InnerText, "text_color", "BackgroundColor3")                
                -- 
                
                -- Element Holder
                    Items.DropdownElements = Library:Create( "Frame" , {
                        Parent = Library.Other;
                        Size = dim2(0, 211, 0, 20);
                        Name = "\0";
                        Position = dim2(0, 0, 0, 21);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        BackgroundColor3 = themes.preset.inline
                    });	Library:Themify(Items.DropdownElements, "inline", "BackgroundColor3")
                    
                    Items.DropdownHolder = Library:Create( "Frame" , {
                        Parent = Items.DropdownElements;
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        BackgroundColor3 = rgb(31, 31, 31)
                    });
                    
                    Library:Create( "UIListLayout" , {
                        Parent = Items.DropdownHolder;
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    Library:Create( "UIPadding" , {
                        PaddingBottom = dim(0, 2);
                        Parent = Items.DropdownElements
                    });                        
                -- 
            end 

            function Cfg.RenderOption(text)
                local Button = Library:Create( "TextButton" , {
                    Parent = Items.DropdownHolder;
                    AutoButtonColor = false;
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    Name = "\0";
                    TextColor3 = themes.preset.deselected;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = text;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    Size = dim2(1, 0, 0, 0);
                    AnchorPoint = vec2(0, 0.5);
                    Position = dim2(0, 4, 0.5, 1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });	Library:Themify(Button, "deselected", "TextColor3")
                
                Library:Create( "UIPadding" , {
                    PaddingTop = dim(0, 4);
                    PaddingBottom = dim(0, 4);
                    Parent = Button;
                    PaddingRight = dim(0, 4);
                    PaddingLeft = dim(0, 4)
                });                   

                table.insert(Cfg.OptionInstances, Button)

                return Button
            end
            
            function Cfg.SetVisible(bool)
                Items.DropdownElements.Position = dim2(0, Items.Outline.AbsolutePosition.X, 0, Items.Outline.AbsolutePosition.Y + 80)
				Items.DropdownElements.Size = dim_offset(Items.Outline.AbsoluteSize.X + 1, 0)
                Items.DropdownElements.Visible = bool 
                Items.DropdownElements.Parent = bool and Library.Items or Library.Other

                Library:Tween(Items.Arrow, {Rotation = bool and 180 or 0})
            end
            
            function Cfg.Set(value)
                local Selected = {}
                local IsTable = type(value) == "table"

                for _,option in Cfg.OptionInstances do 
                    if option.Text == value or (IsTable and table.find(value, option.Text)) then 
                        table.insert(Selected, option.Text)
                        Cfg.MultiItems = Selected
                        option.TextColor3 = themes.preset.text_color
                        option.BackgroundTransparency = 0.95
                    else
                        option.TextColor3 = themes.preset.deselected
                        option.BackgroundTransparency = 1
                    end
                end

                Items.InnerText.Text = if IsTable then table.concat(Selected, ", ") else Selected[1] or ""
                Flags[Cfg.Flag] = if IsTable then Selected else Selected[1]
                
                Cfg.Callback(Flags[Cfg.Flag]) 
            end
            
            function Cfg.RefreshOptions(options) 
                for _,option in Cfg.OptionInstances do 
                    option:Destroy() 
                end
                
                Cfg.OptionInstances = {} 

                for _,option in options do
                    local Button = Cfg.RenderOption(option)
                    
                    Button.MouseButton1Down:Connect(function()
                        if Cfg.Multi then 
                            local Selected = table.find(Cfg.MultiItems, Button.Text)
                            
                            if Selected then 
                                table.remove(Cfg.MultiItems, Selected)
                            else
                                table.insert(Cfg.MultiItems, Button.Text)
                            end
                            
                            Cfg.Set(Cfg.MultiItems) 				
                        else 
                            Cfg.SetVisible(false)
                            Cfg.Open = false
                            
                            Cfg.Set(Button.Text)
                        end
                    end)
                end
            end

            Items.Outline.MouseButton1Click:Connect(function()
                Cfg.Open = not Cfg.Open 

                Cfg.SetVisible(Cfg.Open)
            end)

            Library:Connection(InputService.InputBegan, function(input, game_event)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if not Library:Hovering({Items.DropdownElements, Items.Dropdown}) then
                        Cfg.SetVisible(false)
                        Cfg.Open = false
                    end 
                end 
            end)

            Flags[Cfg.Flag] = {} 
            ConfigFlags[Cfg.Flag] = Cfg.Set
            
            Cfg.RefreshOptions(Cfg.Options)
            Cfg.Set(Cfg.Default)
                
            return setmetatable(Cfg, Library)
        end

        function Library:Label(properties)
            local Cfg = {
                Name = properties.Name or properties.name or "Label",

                -- Other
                Items = {};
            }

            local Items = Cfg.Items; do 
                Items.Label = Library:Create( "Frame" , {
                    Parent = self.Items.Elements;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Items.Title = Library:Create( "TextLabel" , {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.text_color;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = Cfg.Name;
                    Parent = Items.Label;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    RichText = true;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });	Library:Themify(Items.Title, "text_color", "BackgroundColor3")
                
                Items.Components = Library:Create( "Frame" , {
                    Parent = Items.Label;
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Library:Create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = Items.Components;
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });                        
            end 

            function Cfg.Set(Text)
                Items.Title.Text = Text
            end 

            return setmetatable(Cfg, Library)
        end
        
        function Library:Colorpicker(properties) 
            local Cfg = {
                Name = properties.Name or properties.name or "Color", 
                Flag = properties.Flag or properties.flag or properties.Name or properties.name or '' or "Colorpicker",
                Callback = properties.callback or properties.Callback or function() end,

                Color = properties.Color or properties.color or color(1, 1, 1), -- Default to white color if not provided
                Alpha = properties.Alpha or properties.Transparency or properties.alpha or properties.transparency or 0,
                
                -- Other
                Open = false;
                Items = {};
            }
            
            local Picker = self:Keypicker(Cfg)

            local Items = Picker.Items; do
                Cfg.Items = Items
                Cfg.Set = Picker.Set
            end;
            
            Cfg.Set(Cfg.Color, Cfg.Alpha)
            ConfigFlags[Cfg.Flag] = Cfg.Set

            return setmetatable(Cfg, Library)
        end 

function Library:Textbox(properties) 
    local Cfg = {
        Name = properties.Name or "TextBox",
        PlaceHolder = properties.PlaceHolder or properties.PlaceHolderText or properties.Holder or properties.HolderText or "Type here...",
        Default = properties.Default or "",
        Flag = properties.Flag or properties.Name or "TextBox",
        Callback = properties.Callback or function() end,
        
        Items = {};
    }


            Flags[Cfg.Flag] = Cfg.default

            local Items = Cfg.Items; do 
                Items.Textbox = Library:Create( "Frame" , {
                    Parent = self.Items.Elements;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Items.Title = Library:Create( "TextLabel" , {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.text_color;
                    BorderColor3 = rgb(0, 0, 0);
                    RichText = true;
                    Text = Cfg.Name;
                    Parent = Items.Textbox;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });	Library:Themify(Items.Title, "text_color", "BackgroundColor3")
                
                Items.Outline = Library:Create( "Frame" , {
                    Parent = Items.Textbox;
                    Name = "\0";
                    Position = dim2(0, 0, 0, 21);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 20);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(26, 28, 28)
                });
                
                Items.Inline = Library:Create( "Frame" , {
                    Parent = Items.Outline;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(31, 31, 31)
                });
                
Items.Input = Library:Create("TextBox", {
    Parent = Items.Inline;
    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
    Name = "\0";
    -- TextBoxes must be active/selectable for touch input and the mobile keyboard.
    Active = true;
    Selectable = true;
    ClearTextOnFocus = false;
    TextEditable = true;
    MultiLine = false;
    BorderColor3 = rgb(0, 0, 0);
    Text = tostring(Cfg.Default or "");
    PlaceholderText = tostring(Cfg.PlaceHolder or "Type here...");
    Size = dim2(1, -6, 1, 0);
    Selectable = true;
    Position = dim2(0, 3, 0, 0);
    BorderSizePixel = 0;
    TextTruncate = Enum.TextTruncate.AtEnd;
    BackgroundTransparency = 1;
    TextXAlignment = Enum.TextXAlignment.Left;
    AutomaticSize = Enum.AutomaticSize.XY;
    TextColor3 = rgb(239, 239, 239);
    TextSize = 14;
    BackgroundColor3 = rgb(255, 255, 255);
});
                  
            end 
            
            function Cfg.Set(text) 
                Flags[Cfg.Flag] = text

                Items.Input.Text = text

                Cfg.Callback(text)
            end 
            
            -- Explicitly focus on tap/click so mobile devices open the native keyboard.
            Items.Input.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch
                    or input.UserInputType == Enum.UserInputType.MouseButton1 then
                    task.defer(function()
                        if Items.Input and Items.Input.Parent then
                            Items.Input:CaptureFocus()
                        end
                    end)
                end
            end)

            Items.Input:GetPropertyChangedSignal("Text"):Connect(function()
                Cfg.Set(Items.Input.Text) 
            end) 

            if Cfg.default then 
                Cfg.Set(Cfg.default) 
            end

            ConfigFlags[Cfg.Flag] = Cfg.Set

            return setmetatable(Cfg, Library)
        end

        function Library:Keybind(properties) 
            local Cfg = {
                Flag = properties.Flag or properties.flag or properties.Name or properties.name or '';
                Callback = properties.callback or properties.Callback or function() end;
                Name = properties.Name or properties.name or nil; 

                Key = properties.Key or nil;
                Mode = properties.Mode or "Toggle";
                Active = properties.Default or properties.default or false; 
                
                Open = false;
                Binding;
                Ignore = false;

                Items = {}
            }

            Flags[Cfg.Flag] = {
                Mode = Cfg.Mode,
                mode = Cfg.Mode,
                Key = Cfg.Key, 
                key = Cfg.Key, 
                Active = Cfg.Active,
                active = Cfg.Active
            }

            local Items = Cfg.Items; do 
                -- Component
                    Items.KeybindOutline = Library:Create( "TextButton" , {
                        Active = false;
                        LayoutOrder = -1;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        Parent = self.Items.Components;
                        Name = "\0";
                        Size = dim2(0, 28, 0, 14);
                        Selectable = false;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        BackgroundColor3 = rgb(26, 28, 28)
                    });
                    
                    Items.ButtonColor = Library:Create( "Frame" , {
                        Parent = Items.KeybindOutline;
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        BackgroundColor3 = rgb(31, 31, 31)
                    });
                    
                    Library:Create( "UICorner" , {
                        Parent = Items.ButtonColor;
                        CornerRadius = dim(0, 4)
                    });
                    
                    Items.Key = Library:Create( "TextLabel" , {
                        FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                        TextColor3 = themes.preset.text_color;
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "LSHIFT";
                        Parent = Items.ButtonColor;
                        Name = "\0";
                        TextXAlignment = Enum.TextXAlignment.Center;
                        BackgroundTransparency = 1;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        BorderSizePixel = 0;
                        ZIndex = 2;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });	Library:Themify(Items.Key, "text_color", "BackgroundColor3")
                    
                    Library:Create( "UIPadding" , {
                        Parent = Items.Key;
                        PaddingRight = dim(0, 4);
                        PaddingLeft = dim(0, 5);
                        PaddingBottom = dim(0, 2);
                    });
                    
                    Library:Create( "UICorner" , {
                        Parent = Items.KeybindOutline;
                        CornerRadius = dim(0, 4)
                    }); 
                -- 
                
                -- Mode Holder
                    Items.ModeHolder = Library:Create( "TextButton" , {
                        Name = "\0";
                        Text = "";
                        AutoButtonColor = false;
                        Position = dim2(0.5217983722686768, 0, 0.47139304876327515, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 160, 0, 58);
                        Visible = false;
                        Parent = Library.Items;
                        BorderSizePixel = 0;
                        BackgroundColor3 = themes.preset.visible_backgrounds
                    });	Library:Themify(Items.ModeHolder, "visible_backgrounds", "BackgroundColor3")
                    
                    Items.Elements = Library:Create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = Items.ModeHolder;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 7, 0, 7);
                        Size = dim2(1, -14, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    Library:Create( "UIListLayout" , {
                        Parent = Items.Elements;
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    Library:Create( "UIPadding" , {
                        PaddingBottom = dim(0, 15);
                        Parent = Items.Elements
                    });
                    
                    Items.Dropdown = setmetatable(Cfg, Library):Dropdown({Name = "Mode", Options = {"Hold", "Toggle", "Always"}, Flag = Cfg.Flag .. "OPTION_SETTINGS", Callback = function(options)
                        if Cfg.Set then 
                            Cfg.Set(options)
                        end
                    end})
                --
            end 

            function Cfg.SetMode(mode) 
                Cfg.Mode = mode 

                if mode == "Always" then
                    Cfg.Set(true)
                elseif mode == "Hold" then
                    Cfg.Set(false)
                end

                Flags[Cfg.Flag].Mode = mode
            end

            function Cfg.Set(input)
                if type(input) == "boolean" then 
                    Cfg.Active = input

                    if Cfg.Mode == "Always" then 
                        Cfg.Active = true
                    end
                elseif tostring(input):find("Enum") then 
                    input = input.Name == "Escape" and "NONE" or input
                    
                    Cfg.Key = input or "NONE"	
                elseif table.find({"Toggle", "Hold", "Always"}, input) then 
                    if input == "Always" then 
                        Cfg.Active = true 
                    end 

                    Cfg.Mode = input
                    Cfg.SetMode(Cfg.Mode) 
                elseif type(input) == "table" then
                    input.Key = type(input.Key) == "string" and input.Key ~= "NONE" and Library:ConvertEnum(input.key) or input.Key
                    input.Key = input.Key == Enum.KeyCode.Escape and "NONE" or input.Key

                    Cfg.Key = input.Key or "NONE"
                    Cfg.Mode = input.Mode or "Toggle"

                    if input.Active then
                        Cfg.Active = input.Active
                    end

                    Cfg.SetMode(Cfg.Mode) 
                end 

                Cfg.Callback(Cfg.Active)

                local text = (tostring(Cfg.Key) ~= "Enums" and (Keys[Cfg.Key] or tostring(Cfg.Key):gsub("Enum.", "")) or nil)
                local __text = text and tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", "")

                Items.Key.Text = " " .. __text .. " "

                if Items.Keybinds then
                    Items.Keybinds.TextTransparency = 1
                    Library:Tween(Items.Keybinds, {TextTransparency = 0})

                    Items.KeybindsStroke.Transparency = 1
                    Library:Tween(Items.KeybindsStroke, {Transparency = 0})

                    Items.Keybinds.Visible = Cfg.Active
                    Items.Keybinds.Text = string.format("[%s]: %s", __text, Cfg.Name or Cfg.Flag or "Key")
                end 

                Flags[Cfg.Flag] = {
                    mode = Cfg.Mode,
                    Mode = Cfg.Mode,
                    key = Cfg.Key, 
                    Key = Cfg.Key,
                    active = Cfg.Active,
                    Active = Cfg.Active
                }
            end

            function Cfg.SetVisible(bool)
                -- Items.Fade.BackgroundTransparency = 0
                -- Library:Tween(Items.Fade, {BackgroundTransparency = 1})

                Items.ModeHolder.Visible = bool 
                Items.ModeHolder.Position = dim2(0, Items.KeybindOutline.AbsolutePosition.X + 2, 0, Items.KeybindOutline.AbsolutePosition.Y + 74)
            end

            Items.KeybindOutline.MouseButton1Down:Connect(function()
                task.wait()
                Items.Key.Text = " ... "	

                Cfg.Binding = Library:Connection(InputService.InputBegan, function(keycode, game_event)  
                    Cfg.Set(keycode.KeyCode ~= Enum.KeyCode.Unknown and keycode.KeyCode or keycode.UserInputType)
                    
                    Cfg.Binding:Disconnect() 
                    Cfg.Binding = nil
                end)
            end)

            Items.KeybindOutline.MouseButton2Down:Connect(function()
                Cfg.Open = not Cfg.Open 

                Cfg.SetVisible(Cfg.Open)
            end)

            Library:Connection(InputService.InputBegan, function(input, game_event) 
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if not Library:Hovering({Items.ModeHolder, Items.Dropdown.Items.DropdownElements}) then 
                        Items.Dropdown.SetVisible(false)
                        Items.Dropdown.Visible = false

                        Cfg.SetVisible(false)
                        Cfg.Open = false;
                    end 
                end 

                if not game_event then
                    local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

                    if selected_key == Cfg.Key then 
                        if Cfg.Mode == "Toggle" then 
                            Cfg.Active = not Cfg.Active
                            Cfg.Set(Cfg.Active)
                        elseif Cfg.Mode == "Hold" then 
                            Cfg.Set(true)
                        end
                    end
                end
            end)    

            Library:Connection(InputService.InputEnded, function(input, game_event) 
                if game_event then 
                    return 
                end 

                local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType
    
                if selected_key == Cfg.Key then
                    if Cfg.Mode == "Hold" then 
                        Cfg.Set(false)
                    end
                end
            end)
            
            Cfg.Set({Mode = Cfg.Mode, Active = Cfg.Active, Key = Cfg.Key})           
            ConfigFlags[Cfg.Flag] = Cfg.Set
            Items.Dropdown.Set(Cfg.Mode)

            return setmetatable(Cfg, Library)
        end
        
        function Library:Button(properties) 
            local Cfg = {
                Name = properties.Name or properties.name or "TextBox",
                Callback = properties.callback or properties.Callback or function() end,
                 
                -- Other
                Items = {};
            }
            
            local Items = Cfg.Items; do 
                Items.Button = Library:Create( "Frame" , {
                    Parent = self.Items.Elements;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                Items.Outline = Library:Create( "TextButton" , {
                    Active = false;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    Name = "\0";
                    Parent = Items.Button;
                    Size = dim2(1, 0, 0, 20);
                    Selectable = false;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(26, 28, 28)
                });
                
                Items.Inline = Library:Create( "Frame" , {
                    Parent = Items.Outline;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(31, 31, 31)
                });
                
                Items.Title = Library:Create( "TextLabel" , {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.text_color;
                    BorderColor3 = rgb(0, 0, 0);
                    RichText = true;
                    Text = Cfg.Name;
                    Parent = Items.Inline;
                    Name = "\0";
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });	Library:Themify(Items.Title, "text_color", "BackgroundColor3")                                          
            end 

            Items.Outline.MouseButton1Click:Connect(function()
                Items.Title.TextColor3 = rgb(255, 255, 255)
                Library:Tween(Items.Title, {TextColor3 = themes.preset.text_color})
                
                Cfg.Callback()
            end)
            
            return setmetatable(Cfg, Library)
        end

        function Library:Configs(window) 
            local Text;
            local Tab = window:Tab({
                name = "Settings",
                icon = "http://www.roblox.com/asset/?id=6031280882"
            })

            local Section = Tab:Section({Name = "Main", Side = "Left"})
            ConfigHolder = Section:Dropdown({Name = "Configs", Options = {}, Callback = function(option) if Text then Text.Set(option) end end, Flag = "config_Name_list"}); Library:UpdateConfigList()
            Section:Textbox({Name = "Config Name:", Flag = "config_Name_text", default = ""})
            Section:Button({Name = "Save", Callback = function() if Flags["config_Name_text"] == "" then return end writefile(Library.Directory .. "/configs/" .. Flags["config_Name_text"] .. ".cfg", Library:GetConfig()) Library:UpdateConfigList() Notifications:Create({Name = "Saved Config (" ..  Library.Directory .. "/configs/" .. Flags["config_Name_text"] .. ".cfg" .. ")"}) end})
            Section:Button({Name = "Load", Callback = function() if Flags["config_Name_text"] == "" then return end Library:LoadConfig(readfile(Library.Directory .. "/configs/" .. Flags["config_Name_text"] .. ".cfg")) Library:UpdateConfigList() Notifications:Create({Name = "Loaded Config (" ..  Library.Directory .. "/configs/" .. Flags["config_Name_text"] .. ".cfg" .. ")"}) end})
            Section:Button({Name = "Delete", Callback = function() if Flags["config_Name_text"] == "" then return end delfile(Library.Directory .. "/configs/" .. Flags["config_Name_text"] .. ".cfg") Library:UpdateConfigList() Notifications:Create({Name = "Deleted Config (" ..  Library.Directory .. "/configs/" .. Flags["config_Name_text"] .. ".cfg" .. ")"}) end})

            local Section = Tab:Section({Name = "Other", Side = "Right"})
            Section:Label({Name = "Accent Color"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("accent", color) end, Color = themes.preset.accent})
            Section:Label({Name = "Window Outline"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("window_outline", color) end, Color = themes.preset.window_outline})
            Section:Label({Name = "Inline Elements"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("inline", color) end, Color = themes.preset.inline})
            Section:Label({Name = "Main Background"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("background", color) end, Color = themes.preset.background})
            Section:Label({Name = "Visible Backgrounds"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("visible_backgrounds", color) end, Color = themes.preset.visible_backgrounds})
            Section:Label({Name = "Text Color"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("text_color", color) end, Color = themes.preset.text_color})
            Section:Label({Name = "Glow Effect"}):Colorpicker({Callback = function(color, alpha)Library:RefreshTheme("glow", color)end,Color = themes.preset.glow})
            Section:Label({Name = "Deselected Elements"}):Colorpicker({Callback = function(color, alpha) Library:RefreshTheme("deselected", color) end, Color = themes.preset.deselected})

            window.Tweening = true
            Section:Label({Name = "Menu Bind"}):Keybind({Name = "Menu Bind", Callback = function(bool) 
                if window.Tweening then
                    return 
                end 

                window.ToggleMenu(bool) 
            end, Default = true})

            delay(2, function() window.Tweening = false end)
        end
    --

        function Library:ChristmasDecorate(window)
            if Library.Christmas == false then return end

            local ok, err = pcall(function()
                local Items = window.Items
                local Win = Items.Window
                local rng = Random.new()
                local mobile = InputService.TouchEnabled
                local font = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                local GLOW_IMAGE = "rbxassetid://18245826428"

                local RED, GREEN, GOLD, BLUE, PINK = rgb(255, 70, 85), rgb(70, 235, 140), rgb(255, 214, 110), rgb(90, 170, 255), rgb(255, 130, 200)
                local WHITE, ICE, INK = rgb(255, 255, 255), rgb(206, 226, 246), rgb(46, 24, 34)
                local bulbColors = {RED, GOLD, GREEN, BLUE, PINK}
                local PX = 3                      -- screen pixels per art pixel
                local bleed = mobile and 1 or 0   -- hides hairline seams when the menu is scaled down

                -- Pixel art. Each string is one row, each character one art pixel ('.' = empty).
                local ART = {
                    santaBase = {
                        ".......KKKKKK.............",
                        ".....KKRRRRRRKK...........",
                        "....KRRhRRRRRRRK..........",
                        "...KRRhRRRRRRRRRK.........",
                        "...KRRRRRRRRRRRRRK.KKK....",
                        "..KRRRRRRRRRRRRRRrKWWWK...",
                        "..KRRRRRRRRRRRRRrrKWWWK...",
                        ".KWWWWWWWWWWWWWWWWKwwwK...",
                        "KWWWWWWWWWWWWWWWWWWKKK....",
                        "KWwwwwwwwwwwwwwwwwwK......",
                        ".KKSSSSSSSSSSSSSSKK.......",
                        "..KSSSSSSSSSSSSSSsK.......",
                        "..KSSEESSSSSSEESSsK.......",
                        "..KSSEESSSSSSEESSsK.......",
                        ".KWPPSSSSNNSSSSPPWK.......",
                        ".KWWPSSSNNNNSSSPWWK.......",
                        "KWWWWWWWSNNSWWWWWWWK......",
                        "KWWWWWWWWWWWWWWWWWwK......",
                        "KWWWWWWWKKKKWWWWWWwK......",
                        ".KWWWWWWWWWWWWWWWwK.......",
                        ".KwWWWWWWWWWWWWWwwK.......",
                        "KRKwWWWWWWWWWWWwwK........",
                        "KRRKwwWWWWWWWWwwKK........",
                        "KRRRKKwwwwwwwwKKK.........",
                        "KMMRRRKKKKKKKKRRRK........",
                        "KMMKBBBBBGGBBBBBK.........",
                        ".KKKRRRRBGGBRRRRK.........",
                        "...KWWWWWWWWWWWWK.........",
                        "..KBBbBBBK.KBBbBBBK.......",
                        "..KKKKKKKK.KKKKKKKK.......",
                    },
                    santaArmDown = {
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..................RK......",
                        ".................RRK......",
                        "................RRRK......",
                        ".................MMK......",
                        ".................MMK......",
                        ".................KK.......",
                        "..........................",
                        "..........................",
                        "..........................",
                    },
                    santaArmUp1 = {
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        ".....................KK...",
                        "....................KMMK..",
                        "....................KMMK..",
                        "....................KRRK..",
                        "....................KRRK..",
                        "...................KRRRK..",
                        "..................RRRRK...",
                        "..................RRRK....",
                        ".................RRK......",
                        ".................K........",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                    },
                    santaArmUp2 = {
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "......................KK..",
                        ".....................KMMK.",
                        ".....................KMMK.",
                        "....................KRRK..",
                        "....................KRRK..",
                        "....................KRRK..",
                        "...................KRRRK..",
                        "..................RRRRK...",
                        "..................RRRK....",
                        ".................RRK......",
                        ".................K........",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                    },
                    santaBlink = {
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        ".....SS......SS...........",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                    },
                    santaMouth = {
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "........KKKK..............",
                        "........KmmK..............",
                        ".........KK...............",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                        "..........................",
                    },
                    tree = {
                        ".................................",
                        ".................................",
                        ".................................",
                        ".................................",
                        "...............KKK...............",
                        "..............KgWdK..............",
                        ".............KlWWWDK.............",
                        "............KlglggddK............",
                        "............KlllgdddK............",
                        "...........KlglgggddDK...........",
                        "...........Kll1gdgdddK...........",
                        "..........KWWllgggoDWWK..........",
                        "..........KlllldolgdddK..........",
                        ".........KWWWWogggdWWWWK.........",
                        ".........Kwwllggggl2dwwK.........",
                        "........KWWlllgggdgdddWWK........",
                        ".........KKllglggggdDdKK.........",
                        ".........Kll3llgdggddddK.........",
                        ".........KWWgllggggDdWWK.........",
                        "........Klolllgdgg4dddDdK........",
                        "........KllgologggddddddK........",
                        ".......KlllllldgogggdDdddK.......",
                        ".......KWWglllgggdogoddWWK.......",
                        "......KllllllgggglggDd1dodK......",
                        "......KWW2WlllggdgggddWWWWK......",
                        ".....KwwllllggggggldgddddwwK.....",
                        ".....KWWglllllgdgggggdDddWWK.....",
                        "......KKlllgllggggdldddddKK......",
                        "......KWWllllld3ggggdDddWWK......",
                        "......KlllglllgggdggddddDdK......",
                        ".....Kg4llllldglggggddddddoK.....",
                        ".....KlllglllgggdggggddD2ddK.....",
                        ".....KWWllllgggglgodododdWWK.....",
                        "....KlllgllllggdoggggdDdddddK....",
                        "....KlllllogogoggldggddddDddK....",
                        "...Klllgollllgdgggg4gDddddddDK...",
                        "...KWWolllg1lggggdlggdddDddWWK...",
                        "..Kll2glllllldggggggdgdddd3DddK..",
                        "..KWWWWllglllgggdgglggdDddWWWWK..",
                        ".KwwlglllllldglggggdggddddDddwwK.",
                        ".KWWKllKglKlgKgdgggKlgKddKddKWWK.",
                        "..KK.KK.KK.KKKTTTttKKK.KK.KK.KK..",
                        ".............KTTTttK.............",
                        ".............KTTTttK.............",
                        ".............KTTTttK.............",
                        ".............KTTTttK.............",
                        "..............KKKKK..............",
                    },
                    star = {
                        ".....g.....",
                        "....gYg....",
                        "....gYg....",
                        ".gggYyYggg.",
                        "gYYYYyYYYYg",
                        ".gYYyyyYYg.",
                        "..gYYyYYg..",
                        "..gYYYYYg..",
                        ".gYYYgYYYg.",
                        ".gYgg.ggYg.",
                        "..g.....g..",
                    },
                    mound = {
                        "..............WiWWWWiWWWWiWWWWi..............",
                        "........WWiWWWWWWWWWWWWWWWWWWWWWWWWiW........",
                        "....WiWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWi....",
                        "..WWWWWWwwwwwwwwwwwwwwwwwwwwwwwwwwwwwWWWWWW..",
                        ".WwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwW.",
                        "iwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwW",
                    },
                    moundSmall = {
                        "..........iWWWWiWWWWiWWWWiWWWW..........",
                        "....WiWWWWWWWWWWWWWWWWWWWWWWWWiWWWWi....",
                        ".WWWwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwWWW.",
                        "iwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwW",
                    },
                    giftA = {
                        "..YY.YY..",
                        ".Y..Y..Y.",
                        "..YYYYY..",
                        "KKKKYKKKK",
                        "KAAAYAAAK",
                        "KYYYYYYYK",
                        "KAAAYAAAK",
                        "KaaaYaaaK",
                        "KKKKKKKKK",
                    },
                    giftB = {
                        "....YY.YY....",
                        "...Y.YYY.Y...",
                        "KKKKKKYKKKKKK",
                        "KAAAAAYAAAAAK",
                        "KAAAAAYAAAAAK",
                        "KaaaaaYaaaaaK",
                        "KKKKKKKKKKKKK",
                    },
                    giftC = {
                        "..Y.Y..",
                        "...Y...",
                        "KKKYKKK",
                        "KAAYAAK",
                        "KAAYAAK",
                        "KAAYAAK",
                        "KYYYYYK",
                        "KAAYAAK",
                        "KaaYaaK",
                        "KKKKKKK",
                    },
                    bow = {
                        "KK.....KK",
                        "KRK...KRK",
                        "KRRKKKRRK",
                        "KRRRrRRRK",
                        "KRRKrKRRK",
                        "KRK.r.KRK",
                        "KK.KrK.KK",
                        "..KrKrK..",
                        "..KK.KK..",
                    },
                    deerBody = {
                        "..............a.a..a.a..",
                        "..............aaa..aaa..",
                        "...............a....a...",
                        "...............aKKKKa...",
                        "..............KKBBBBKK..",
                        "..............bBBBBEBBK.",
                        "..............KBBBBBBcNN",
                        "...............KBBBccNN.",
                        "...............KBBBKKK..",
                        "..KKKKKKKKKKKKKRRRRK....",
                        ".KBBBBBBBBBBBBBRGGRK....",
                        "WKBBBBBBBBBBBBBBRRBK....",
                        "WKBBBBBBBBBBBBBBBBBK....",
                        ".KbBBBBBBBBBBBBBBBBK....",
                        ".KbbccccccccccccBBK.....",
                        "..KKKKKKKKKKKKKKKK......",
                    },
                    deerLegsA = {
                        ".KbK.KbK.....KbKKbK.....",
                        "KbK.KbK.......KbKKbK....",
                        "KbK.KbK........KbKKbK...",
                        "KHK.KHK.........KHKKHK..",
                        "KKK.KKK.........KKKKKK..",
                        "........................",
                    },
                    deerLegsB = {
                        "...KbKKbK...KbKKbK......",
                        "....KbKKbK.KbKKbK.......",
                        ".....KbKKHKHKKbK........",
                        ".....KHKKKKKKKHK........",
                        ".....KKK.....KKK........",
                        "........................",
                    },
                    sleigh = {
                        "....KKKK......................",
                        "...KOOOOK.....KKKK............",
                        "..KOOoOOOK..KKRRRRK...........",
                        "..KOOOOOOK.KWKRRRRRK..........",
                        "..KOOOOOOK.KKWWWWWWWK.........",
                        "..KOOOOOOK...KSSSESK..........",
                        "..KOoOOOOK...KWWSSNK..........",
                        "KK.KOOOOOK...KWWWWWK.....KKK..",
                        "KRKKOOOOOKKKKRWWWWRKK...KRRRK.",
                        "KRRKKKKKKKRRRRRWWRRMMK.KRRKRK.",
                        "KRRRRRRRRRRRRRRRRRKKKKKRRKKKK.",
                        "KRRRRRRRRRRRRRRRRRRRRRRRRK....",
                        "KGGGGGGGGGGGGGGGGGGGGGGGGK....",
                        "KRRRRRRRRRRRRRRRRRRRRRRRK.....",
                        ".KrrrrrrrrrrrrrrrrrrrrrK......",
                        "..KKKKKKKKKKKKKKKKKKKKK.......",
                        "....KgK.........KgK...........",
                        "....KgK.........KgK.......KKK.",
                        ".KKKKgKKKKKKKKKKKgKKKKKKKKKGGK",
                        "KGGGGGGGGGGGGGGGGGGGGGGGGGGKKG",
                        ".KKKKKKKKKKKKKKKKKKKKKKKKKK.K.",
                    },
                }

                local PAL = {
                    santa = {["K"] = rgb(46, 24, 34), ["R"] = rgb(214, 44, 58), ["r"] = rgb(158, 26, 46), ["h"] = rgb(246, 110, 110), ["W"] = rgb(255, 255, 255), ["w"] = rgb(204, 216, 234), ["S"] = rgb(255, 208, 172), ["s"] = rgb(232, 170, 138), ["P"] = rgb(246, 150, 150), ["N"] = rgb(228, 108, 100), ["E"] = rgb(44, 32, 44), ["G"] = rgb(255, 210, 92), ["B"] = rgb(48, 44, 58), ["b"] = rgb(98, 92, 112), ["M"] = rgb(60, 176, 104), ["m"] = rgb(128, 30, 44)},
                    tree = {["K"] = rgb(10, 44, 30), ["l"] = rgb(64, 190, 106), ["g"] = rgb(38, 152, 84), ["d"] = rgb(26, 116, 66), ["D"] = rgb(18, 86, 52), ["W"] = rgb(255, 255, 255), ["w"] = rgb(206, 224, 244), ["T"] = rgb(132, 86, 52), ["t"] = rgb(98, 62, 40), ["o"] = rgb(255, 214, 110), ["1"] = rgb(255, 70, 85), ["2"] = rgb(255, 214, 110), ["3"] = rgb(90, 170, 255), ["4"] = rgb(255, 130, 200)},
                    star = {["Y"] = rgb(255, 214, 96), ["y"] = rgb(255, 246, 190), ["g"] = rgb(196, 136, 36)},
                    mound = {["W"] = rgb(255, 255, 255), ["w"] = rgb(208, 226, 246), ["i"] = rgb(232, 242, 255)},
                    giftR = {["K"] = rgb(60, 14, 24), ["A"] = rgb(222, 52, 66), ["a"] = rgb(170, 30, 48), ["Y"] = rgb(255, 214, 96)},
                    giftG = {["K"] = rgb(10, 50, 32), ["A"] = rgb(48, 170, 96), ["a"] = rgb(30, 126, 72), ["Y"] = rgb(255, 80, 92)},
                    giftB = {["K"] = rgb(16, 36, 80), ["A"] = rgb(78, 150, 240), ["a"] = rgb(52, 108, 196), ["Y"] = rgb(255, 255, 255)},
                    giftY = {["K"] = rgb(96, 60, 10), ["A"] = rgb(255, 206, 90), ["a"] = rgb(220, 160, 50), ["Y"] = rgb(222, 52, 66)},
                    bow = {["K"] = rgb(70, 12, 24), ["R"] = rgb(226, 50, 64), ["r"] = rgb(150, 24, 42)},
                    deer = {["K"] = rgb(52, 30, 22), ["B"] = rgb(160, 106, 64), ["b"] = rgb(116, 76, 46), ["c"] = rgb(222, 188, 146), ["a"] = rgb(206, 170, 120), ["E"] = rgb(30, 22, 26), ["N"] = rgb(60, 40, 36), ["W"] = rgb(255, 255, 255), ["R"] = rgb(214, 44, 58), ["G"] = rgb(255, 210, 92), ["H"] = rgb(40, 32, 36)},
                    sleigh = {["K"] = rgb(46, 24, 34), ["R"] = rgb(214, 44, 58), ["r"] = rgb(158, 26, 46), ["G"] = rgb(255, 210, 92), ["g"] = rgb(200, 144, 44), ["O"] = rgb(150, 100, 62), ["o"] = rgb(190, 138, 90), ["W"] = rgb(255, 255, 255), ["S"] = rgb(255, 208, 172), ["E"] = rgb(44, 32, 44), ["N"] = rgb(228, 108, 100), ["M"] = rgb(60, 176, 104)},
                }

                local giftPals = {PAL.giftR, PAL.giftG, PAL.giftB, PAL.giftY}

                local state = {
                    snow = true, snowAmount = 0.7,
                    lights = true, lightMode = "Twinkle", lightSpeed = 1,
                    trees = true, santa = true,
                    autoFly = true, flyInterval = 14,
                }

                -- Every decoration lives under an "XmasDecor" layer so the menu fade can skip it.
                local roots, shown = {}, true

                local function applyVisibility()
                    for _, r in ipairs(roots) do
                        r.obj.Visible = shown and (r.key == nil or state[r.key] == true)
                    end
                end

                local function layer(parent, props, key)
                    local f = Library:Create("Frame", {
                        Parent = parent; Name = "XmasDecor"; BackgroundTransparency = 1; BorderSizePixel = 0;
                    })
                    for k, v in pairs(props) do
                        f[k] = v
                    end
                    roots[#roots + 1] = {obj = f, key = key}
                    return f
                end

                Library.XmasSetShown = function(bool)
                    shown = bool
                    applyVisibility()
                end

                local function box(parent, pos, size, col, z)
                    return Library:Create("Frame", {
                        Parent = parent; Name = "\0"; BackgroundColor3 = col; BorderSizePixel = 0;
                        Position = pos; Size = size; ZIndex = z or 1;
                    })
                end

                -- Soft round glow made of stacked translucent discs (no image, so no box around the art).
                local GLOW_K = {0.16, 0.22, 0.3}
                local function setGlow(g, transp)
                    local a = 1 - transp
                    for i, ring in ipairs(g.rings) do
                        ring.BackgroundTransparency = 1 - a * GLOW_K[i]
                    end
                end

                local function glow(parent, cx, cy, size, col, transp, z, height)
                    local root = Library:Create("Frame", {
                        Parent = parent; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                        AnchorPoint = vec2(0.5, 0.5); Position = dim_offset(cx, cy); Size = dim_offset(size, height or size); ZIndex = z or 1;
                    })
                    local g = {root = root, rings = {}}
                    for i, s in ipairs({1, 0.66, 0.36}) do
                        local ring = box(root, dim2(0.5, 0, 0.5, 0), dim2(s, 0, s, 0), col, z or 1)
                        ring.AnchorPoint = vec2(0.5, 0.5)
                        Library:Create("UICorner", {Parent = ring; CornerRadius = dim(1, 0)})
                        g.rings[i] = ring
                    end
                    setGlow(g, transp)
                    return g
                end

                -- Draws a sprite, merging equal neighbouring pixels into as few frames as possible.
                local function sprite(parent, rows, pal, opts)
                    opts = opts or {}
                    local px = opts.px or PX
                    local h, w = #rows, #rows[1]
                    local z = opts.z or 1
                    local single = opts.single
                    local holder = Library:Create("Frame", {
                        Parent = parent; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                        Position = dim_offset((opts.x or 0) * px, (opts.y or 0) * px);
                        Size = dim_offset(w * px, h * px); ZIndex = z;
                    })
                    local used, marks = {}, {}

                    for y = 1, h do
                        local row = rows[y]
                        local x = 1
                        while x <= w do
                            local ch = string.sub(row, x, x)
                            local col = pal[ch]
                            if col == nil or used[(y - 1) * w + x] then
                                x = x + 1
                            else
                                local run, tall = 1, 1
                                local solo = single ~= nil and single[ch] == true
                                if not solo then
                                    while x + run <= w and string.sub(row, x + run, x + run) == ch and not used[(y - 1) * w + x + run] do
                                        run = run + 1
                                    end
                                    local grow = true
                                    while grow and y + tall <= h do
                                        local nrow = rows[y + tall]
                                        for k = 0, run - 1 do
                                            if string.sub(nrow, x + k, x + k) ~= ch or used[(y + tall - 1) * w + x + k] then
                                                grow = false
                                                break
                                            end
                                        end
                                        if grow then
                                            tall = tall + 1
                                        end
                                    end
                                    for dy = 0, tall - 1 do
                                        for k = 0, run - 1 do
                                            used[(y + dy - 1) * w + x + k] = true
                                        end
                                    end
                                end
                                local dx = opts.flip and (w - (x - 1) - run) or (x - 1)
                                local f = box(holder, dim_offset(dx * px, (y - 1) * px), dim_offset(run * px + bleed, tall * px + bleed), col, z)
                                if solo then
                                    marks[#marks + 1] = {obj = f, ch = ch, cx = dx * px + px / 2, cy = (y - 1) * px + px / 2}
                                end
                                x = x + run
                            end
                        end
                    end

                    return holder, marks
                end

                -- Shared light registry: garland bulbs and tree ornaments all follow the same pattern.
                local lights = {}
                local function addLight(obj, halo, col)
                    local i = #lights + 1
                    lights[i] = {
                        obj = obj, halo = halo, col = col, dark = col:Lerp(rgb(8, 14, 11), 0.74), i = i,
                        phase = rng:NextNumber(0, 6.28), rate = rng:NextNumber(1.6, 3.4),
                    }
                end

                ---------------------------------------------------------------- title bar
                if Items.SectionTitle and window.Prefix == "inferno." then
                    Items.SectionTitle.Text = '<font color="rgb(255,255,255)">christmas.</font>update'
                end

                local caneRows = {}
                if Items.TitleHolder then
                    -- Candy-cane rule under the title: two offset rows of blocks read as a diagonal stripe.
                    local cane = layer(Items.TitleHolder, {
                        Position = dim2(0, 0, 1, -6); Size = dim2(1, 0, 0, 6); ClipsDescendants = true;
                        BackgroundTransparency = 0; BackgroundColor3 = WHITE; ZIndex = 5;
                    })
                    for r = 0, 1 do
                        local strip = Library:Create("Frame", {
                            Parent = cane; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                            Position = dim_offset(0, r * 3); Size = dim_offset(2040, 3); ZIndex = 5;
                        })
                        for i = 0, 84 do
                            box(strip, dim_offset(i * 24, 0), dim_offset(12, 3), rgb(226, 50, 64), 5)
                        end
                        caneRows[#caneRows + 1] = {obj = strip, shift = r * 3}
                    end

                    local countdown = Library:Create("TextLabel", {
                        Parent = Items.TitleHolder; Name = "\0"; BackgroundTransparency = 1;
                        AnchorPoint = vec2(1, 0.5); Position = dim2(1, -12, 0.5, -1);
                        AutomaticSize = Enum.AutomaticSize.XY; TextSize = 13; ZIndex = 2;
                        TextColor3 = themes.preset.text_color; FontFace = font; Text = "";
                    }); Library:Themify(countdown, "text_color", "TextColor3")

                    local function refresh()
                        local now = os.time()
                        local d = os.date("*t", now)
                        if d.month == 12 and d.day == 25 then
                            countdown.Text = "Merry Christmas!"
                            return
                        end
                        local target = os.time({year = d.year, month = 12, day = 25, hour = 0})
                        if target <= now then
                            target = os.time({year = d.year + 1, month = 12, day = 25, hour = 0})
                        end
                        local left = target - now
                        countdown.Text = string.format("%dd %02dh until Christmas", math.floor(left / 86400), math.floor((left % 86400) / 3600))
                    end

                    task.spawn(function()
                        while Win.Parent do
                            refresh()
                            task.wait(30)
                        end
                    end)
                end

                ---------------------------------------------------------------- window glow + border
                if Items.Glow then
                    Items.Glow.Size = dim2(1, 60, 1, 60)
                    Items.Glow.Position = dim2(0, -30, 0, -30)
                end

                local outer = Library:Create("ImageLabel", {
                    Parent = Win; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                    Position = dim2(0, -60, 0, -60); Size = dim2(1, 120, 1, 120);
                    Image = GLOW_IMAGE; ImageColor3 = GOLD; ImageTransparency = 0.84;
                    ScaleType = Enum.ScaleType.Slice; SliceCenter = rect(vec2(21, 21), vec2(79, 79)); ZIndex = 0;
                })

                local border = Library:Create("UIStroke", {Parent = Win; Color = RED; Thickness = 2; Transparency = 0.15})
                local cycle = {RED, GOLD, GREEN}

                ---------------------------------------------------------------- snow resting on the window
                local glints = {}
                do
                    local cap = layer(Win, {Position = dim2(0, -4, 0, 0); Size = dim2(1, 8, 0, 0); ZIndex = 24})
                    local N = 72
                    for i = 0, N - 1 do
                        local fromEdge = math.min(i, N - 1 - i)
                        local h = 7 + 3 * math.sin(i * 0.55) + 2 * math.sin(i * 1.37 + 1.3) + 1.5 * math.sin(i * 0.21 + 4)
                        h = math.min(h, 2 + fromEdge * 2.2)
                        h = math.max(2, math.floor(h / 2 + 0.5) * 2)
                        local drip = math.floor((1.5 + 2 * math.sin(i * 0.9 + 2) + 1.2 * math.sin(i * 2.3)) / 2 + 0.5) * 2
                        drip = math.clamp(drip, 0, 4)

                        local col = box(cap, dim2(i / N, 0, 0, -h), dim2(1 / N, 1, 0, h + drip), WHITE, 24)
                        box(col, dim2(0, 0, 1, -2), dim2(1, 0, 0, 2), ICE, 25)
                        if h >= 8 then
                            box(col, dim2(0, 0, 0, 2), dim2(1, 0, 0, 2), rgb(238, 246, 255), 25)
                        end

                        if i % 7 == 3 and fromEdge > 2 then
                            local len = rng:NextInteger(2, 3) * 2
                            local ice = box(cap, dim2((i + 0.5) / N, 0, 0, drip), dim_offset(4, len), rgb(186, 222, 250), 23)
                            ice.AnchorPoint = vec2(0.5, 0)
                            ice.BackgroundTransparency = 0.1
                            local tip = box(ice, dim2(0.5, 0, 1, 0), dim_offset(2, 3), rgb(214, 238, 255), 23)
                            tip.AnchorPoint = vec2(0.5, 0)
                            tip.BackgroundTransparency = 0.1
                        end
                    end

                    for i = 1, 4 do
                        local g = box(cap, dim2(0.5, 0, 0, -4), dim_offset(0, 0), WHITE, 27)
                        g.AnchorPoint = vec2(0.5, 0.5)
                        g.Rotation = 45
                        g.Visible = false
                        glints[i] = {obj = g, t0 = i * 0.7, dur = 0.7}
                    end
                end

                ---------------------------------------------------------------- string lights under the window
                do
                    local garland = layer(Win, {Position = dim2(0, 0, 1, 0); Size = dim2(1, 0, 0, 0); ZIndex = 22}, "lights")
                    local SWAGS, SEG = 6, 24
                    local n = 0
                    for s = 0, SWAGS - 1 do
                        for k = 0, SEG - 1 do
                            local u = (k + 0.5) / SEG
                            local sag = math.floor(4 * u * (1 - u) * 16 / 2 + 0.5) * 2
                            box(garland, dim2((s + k / SEG) / SWAGS, 0, 0, sag), dim2(1 / (SWAGS * SEG), 1, 0, 2), rgb(22, 74, 46), 22)

                            if k % 4 == 2 then
                                n = n + 1
                                local col = bulbColors[(n - 1) % #bulbColors + 1]
                                local fx = (s + u) / SWAGS
                                local halo = glow(garland, 0, 0, 30, col, 0.5, 21)
                                halo.root.Position = dim2(fx, 0, 0, sag + 10)
                                local socket = box(garland, dim2(fx, 0, 0, sag + 2), dim_offset(4, 3), rgb(58, 70, 62), 23)
                                socket.AnchorPoint = vec2(0.5, 0)
                                local bulb = box(garland, dim2(fx, 0, 0, sag + 5), dim_offset(8, 10), col, 23)
                                bulb.AnchorPoint = vec2(0.5, 0)
                                Library:Create("UICorner", {Parent = bulb; CornerRadius = dim(0, 4)})
                                local shine = box(bulb, dim_offset(2, 2), dim_offset(2, 2), WHITE, 24)
                                shine.BackgroundTransparency = 0.3
                                addLight(bulb, halo, col)
                            end
                        end
                    end

                    for s = 0, SWAGS do
                        local bow = sprite(garland, ART.bow, PAL.bow, {px = 2, z = 25})
                        bow.AnchorPoint = vec2(0.5, 0)
                        bow.Position = dim2(s / SWAGS, 0, 0, -6)
                    end

                    -- strands down both sides, stopping above the trees
                    local SIDE_SWAGS, SIDE_SEG, SPAN, TOP = 3, 16, 0.6, 0.03
                    for _, side in ipairs({-1, 1}) do
                        local strand = layer(Win, {Position = dim2(side < 0 and 0 or 1, 0, 0, 0); Size = dim2(0, 0, 1, 0); ZIndex = 22}, "lights")
                        for s = 0, SIDE_SWAGS - 1 do
                            for k = 0, SIDE_SEG - 1 do
                                local u = (k + 0.5) / SIDE_SEG
                                local sag = math.floor(4 * u * (1 - u) * 12 / 2 + 0.5) * 2
                                local fy = TOP + (s + k / SIDE_SEG) / SIDE_SWAGS * SPAN
                                box(strand, dim2(0, side < 0 and (-sag - 2) or sag, fy, 0), dim2(0, 2, SPAN / (SIDE_SWAGS * SIDE_SEG), 1), rgb(22, 74, 46), 22)

                                if k % 4 == 2 then
                                    n = n + 1
                                    local col = bulbColors[(n - 1) % #bulbColors + 1]
                                    local by = TOP + (s + u) / SIDE_SWAGS * SPAN
                                    local anchor = vec2(side < 0 and 1 or 0, 0.5)
                                    local halo = glow(strand, 0, 0, 30, col, 0.5, 21)
                                    halo.root.Position = dim2(0, side * (sag + 10), by, 0)
                                    local socket = box(strand, dim2(0, side * (sag + 2), by, 0), dim_offset(3, 4), rgb(58, 70, 62), 23)
                                    socket.AnchorPoint = anchor
                                    local bulb = box(strand, dim2(0, side * (sag + 5), by, 0), dim_offset(10, 8), col, 23)
                                    bulb.AnchorPoint = anchor
                                    Library:Create("UICorner", {Parent = bulb; CornerRadius = dim(0, 4)})
                                    local shine = box(bulb, dim_offset(side < 0 and 2 or 6, 2), dim_offset(2, 2), WHITE, 24)
                                    shine.BackgroundTransparency = 0.3
                                    addLight(bulb, halo, col)
                                end
                            end
                        end
                        for s = 0, SIDE_SWAGS do
                            local bow = sprite(strand, ART.bow, PAL.bow, {px = 2, z = 25})
                            bow.AnchorPoint = vec2(0.5, 0.5)
                            bow.Position = dim2(0, 0, TOP + s / SIDE_SWAGS * SPAN, 0)
                        end
                    end
                end

                ---------------------------------------------------------------- trees
                local stars = {}
                local function buildTree(side)
                    local t = layer(Win, {
                        AnchorPoint = vec2(side < 0 and 1 or 0, 1);
                        Position = dim2(side < 0 and 0 or 1, side * 8, 1, 10);
                        Size = dim_offset(45 * PX, 54 * PX); ZIndex = 26;
                    }, "trees")
                    local ox = 6 * PX

                    glow(t, 22.5 * PX, 30 * PX, 250, GREEN, 0.9, 1)

                    local pine, marks = sprite(t, ART.tree, PAL.tree, {z = 2, single = {["1"] = true, ["2"] = true, ["3"] = true, ["4"] = true}})
                    pine.Position = dim_offset(ox, 5 * PX)
                    for _, m in ipairs(marks) do
                        local col = PAL.tree[m.ch]
                        local halo = glow(pine, m.cx, m.cy, 24, col, 0.5, 3)
                        addLight(m.obj, halo, col)
                    end

                    local sx, sy = ox + 16.5 * PX, 5.5 * PX
                    local starGlow = glow(t, sx, sy, 80, GOLD, 0.5, 3)
                    local star = sprite(t, ART.star, PAL.star, {z = 4})
                    star.Position = dim_offset(ox + 11 * PX, 0)
                    local rayH = box(t, dim_offset(sx, sy), dim_offset(20, 2), WHITE, 5)
                    local rayV = box(t, dim_offset(sx, sy), dim_offset(2, 20), WHITE, 5)
                    rayH.AnchorPoint = vec2(0.5, 0.5)
                    rayV.AnchorPoint = vec2(0.5, 0.5)
                    stars[#stars + 1] = {glow = starGlow, h = rayH, v = rayV, phase = side}

                    local mound = sprite(t, ART.mound, PAL.mound, {z = 6})
                    mound.Position = dim_offset(0, 48 * PX)

                    local a = sprite(t, ART.giftA, side < 0 and PAL.giftR or PAL.giftY, {z = 7})
                    a.Position = dim_offset(2 * PX, 43 * PX)
                    local c = sprite(t, ART.giftC, side < 0 and PAL.giftB or PAL.giftG, {z = 7})
                    c.Position = dim_offset(33 * PX, 42 * PX)
                    local b = sprite(t, ART.giftB, side < 0 and PAL.giftG or PAL.giftR, {z = 8})
                    b.Position = dim_offset(side < 0 and 22 * PX or 9 * PX, 46 * PX)
                    return t
                end

                buildTree(-1)
                buildTree(1)

                ---------------------------------------------------------------- snowfall
                local flakeSets = {}

                local function makeFlakes(parent, count, maxSize, crystals)
                    local list = {}
                    for i = 1, count do
                        local depth = rng:NextNumber(0.3, 1)
                        local size = math.max(2, math.floor(depth * maxSize + 0.5))
                        local alpha = 1 - depth * 0.85
                        local obj
                        local spin = 0
                        if crystals and depth > 0.72 and i % 3 == 0 then
                            local len = size + 5
                            obj = box(parent, dim2(0, 0, 0, 0), dim_offset(len, 2), WHITE, 1)
                            for _, rot in ipairs({90, 45, 135}) do
                                local arm = box(obj, dim2(0.5, 0, 0.5, 0), rot == 90 and dim2(1, 0, 1, 0) or dim2(0.7, 0, 1, 0), WHITE, 1)
                                arm.AnchorPoint = vec2(0.5, 0.5)
                                arm.Rotation = rot
                                arm.BackgroundTransparency = alpha
                            end
                            spin = rng:NextNumber(-70, 70)
                        else
                            obj = box(parent, dim2(0, 0, 0, 0), dim_offset(size, size), WHITE, 1)
                        end
                        obj.AnchorPoint = vec2(0.5, 0.5)
                        obj.BackgroundTransparency = alpha
                        list[i] = {
                            obj = obj, x = rng:NextNumber(), y = rng:NextNumber(),
                            speed = 0.035 + 0.085 * depth, sway = rng:NextNumber(0.003, 0.014),
                            t = rng:NextNumber(0, 6.28), spin = spin, drift = depth,
                        }
                    end
                    flakeSets[#flakeSets + 1] = {list = list, n = count}
                end

                local function refreshFlakes()
                    for _, set in ipairs(flakeSets) do
                        set.n = math.floor(#set.list * state.snowAmount + 0.5)
                        for i, fl in ipairs(set.list) do
                            fl.obj.Visible = i <= set.n
                        end
                    end
                end

                local sky = layer(Library.Items, {Size = dim2(1, 0, 1, 0); ZIndex = 0}, "snow")
                makeFlakes(sky, mobile and 60 or 110, 6, true)

                if Items.PageHolder then
                    local pageSnow = layer(Items.PageHolder, {Size = dim2(1, 0, 1, 0); ClipsDescendants = true; ZIndex = 3}, "snow")
                    makeFlakes(pageSnow, 34, 3, false)
                end

                local comet = box(sky, dim2(0, 0, 0, 0), dim_offset(110, 2), WHITE, 1)
                comet.AnchorPoint = vec2(1, 0.5)
                comet.Rotation = 24
                comet.Visible = false
                Library:Create("UIGradient", {Parent = comet; Transparency = numseq{numkey(0, 1), numkey(1, 0)}})

                refreshFlakes()

                ---------------------------------------------------------------- Santa in the sidebar
                local santa = {hop = -10, blinkAt = 3, blinkEnd = 0, waveEnd = 0, talkEnd = 0, bubbleEnd = 0, bubbleOn = false}
                local phrases = {"Ho ho ho!", "Merry Christmas!", "Jingle bells!", "Happy holidays!", "Naughty or nice?", "Cookies, please!"}
                local say, wave, fly = function() end, function() end, function() end
                local flying = false

                if Items.TabHolderFrame then
                    local root = layer(Items.TabHolderFrame, {
                        AnchorPoint = vec2(0.5, 1); Position = dim2(0.5, 0, 1, -5);
                        Size = dim_offset(132, 112); ZIndex = 6;
                    }, "santa")

                    santa.glow = glow(root, 66, 62, 170, GOLD, 0.86, 1)

                    local ground = sprite(root, ART.moundSmall, PAL.mound, {z = 2})
                    ground.Position = dim_offset(6, 100)
                    local g1 = sprite(root, ART.giftB, PAL.giftG, {z = 3})
                    g1.Position = dim_offset(0, 86)
                    local g2 = sprite(root, ART.giftC, PAL.giftB, {z = 3})
                    g2.Position = dim_offset(104, 78)
                    local g3 = sprite(root, ART.giftA, PAL.giftY, {px = 2, z = 4})
                    g3.Position = dim_offset(92, 90)

                    local rig = Library:Create("Frame", {
                        Parent = root; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                        Position = dim_offset(36, 14); Size = dim_offset(26 * PX, 30 * PX); ZIndex = 5;
                    })
                    santa.rig = rig
                    sprite(rig, ART.santaBase, PAL.santa, {z = 1})
                    santa.armDown = sprite(rig, ART.santaArmDown, PAL.santa, {z = 2})
                    santa.armUp1 = sprite(rig, ART.santaArmUp1, PAL.santa, {z = 2})
                    santa.armUp2 = sprite(rig, ART.santaArmUp2, PAL.santa, {z = 2})
                    santa.blink = sprite(rig, ART.santaBlink, PAL.santa, {z = 3})
                    santa.mouth = sprite(rig, ART.santaMouth, PAL.santa, {z = 3})
                    santa.armUp1.Visible = false
                    santa.armUp2.Visible = false
                    santa.blink.Visible = false
                    santa.mouth.Visible = false

                    local bubble = Library:Create("Frame", {
                        Parent = root; Name = "\0"; BackgroundColor3 = WHITE; BackgroundTransparency = 1; BorderSizePixel = 0;
                        AnchorPoint = vec2(0.5, 1); Position = dim2(0.5, 0, 0, 12); Size = dim_offset(112, 22); ZIndex = 20;
                    })
                    Library:Create("UICorner", {Parent = bubble; CornerRadius = dim(0, 5)})
                    local bubbleStroke = Library:Create("UIStroke", {Parent = bubble; Color = INK; Thickness = 1; Transparency = 1})
                    local tail = box(bubble, dim2(0.5, -8, 1, 0), dim_offset(7, 7), WHITE, 20)
                    tail.AnchorPoint = vec2(0.5, 0.5)
                    tail.Rotation = 45
                    tail.BackgroundTransparency = 1
                    local bubbleText = Library:Create("TextLabel", {
                        Parent = bubble; Name = "\0"; BackgroundTransparency = 1; Size = dim2(1, 0, 1, 0);
                        Text = ""; TextSize = 12; TextColor3 = rgb(158, 26, 46); TextTransparency = 1;
                        FontFace = font; ZIndex = 22;
                    })

                    local function setBubble(on)
                        santa.bubbleOn = on
                        local info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                        Library:Tween(bubble, {BackgroundTransparency = on and 0.02 or 1}, info)
                        Library:Tween(tail, {BackgroundTransparency = on and 0.02 or 1}, info)
                        Library:Tween(bubbleStroke, {Transparency = on and 0.2 or 1}, info)
                        Library:Tween(bubbleText, {TextTransparency = on and 0 or 1}, info)
                    end
                    santa.setBubble = setBubble

                    local clicker = Library:Create("TextButton", {
                        Parent = root; Name = "\0"; BackgroundTransparency = 1; Text = ""; AutoButtonColor = false;
                        Position = dim_offset(30, 10); Size = dim_offset(76, 98); ZIndex = 30; BorderSizePixel = 0;
                    })
                    clicker.MouseButton1Click:Connect(function()
                        santa.hop = santa.clock or 0
                        if not flying then
                            task.spawn(fly)
                        end
                    end)

                    say = function(text, hold)
                        hold = hold or 2.2
                        bubbleText.Text = text
                        santa.talkEnd = (santa.clock or 0) + hold
                        santa.bubbleEnd = (santa.clock or 0) + hold + 0.3
                        setBubble(true)
                    end

                    wave = function(seconds)
                        santa.waveEnd = (santa.clock or 0) + (seconds or 2.2)
                    end
                end

                ---------------------------------------------------------------- sleigh fly-by
                local function spark(px, py)
                    local size = rng:NextInteger(1, 3) * 2
                    local col = (rng:NextNumber() < 0.6) and GOLD or WHITE
                    local f = box(Library.Items, dim_offset(px + rng:NextNumber(-6, 6), py + rng:NextNumber(-8, 8)), dim_offset(size, size), col, 499)
                    f.AnchorPoint = vec2(0.5, 0.5)
                    f.Rotation = 45
                    local info = TweenInfo.new(0.9, Enum.EasingStyle.Sine)
                    Library:Tween(f, {
                        Position = dim_offset(px + rng:NextNumber(-24, 24), py + rng:NextNumber(24, 60));
                        BackgroundTransparency = 1; Rotation = 45 + rng:NextNumber(-120, 120);
                    }, info)
                    task.delay(1, function() f:Destroy() end)
                end

                local function dropGift(px, py)
                    local arts = {ART.giftA, ART.giftC}
                    local g = sprite(Library.Items, arts[rng:NextInteger(1, 2)], giftPals[rng:NextInteger(1, #giftPals)], {px = 2, z = 499})
                    g.AnchorPoint = vec2(0.5, 0.5)
                    g.Position = dim_offset(px, py)
                    local shrink = Library:Create("UIScale", {Parent = g; Scale = 1})
                    Library:Tween(g, {
                        Position = dim_offset(px + rng:NextNumber(-30, 30), py + 150);
                        Rotation = rng:NextNumber(-160, 160);
                    }, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In))
                    task.delay(1.05, function()
                        if shrink.Parent then
                            Library:Tween(shrink, {Scale = 0}, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In))
                        end
                    end)
                    task.delay(1.5, function() g:Destroy() end)
                end

                local function buildFlyer(dir)
                    local UW, UH = 110, 26
                    local scale = mobile and 0.7 or 1
                    local flip = dir == -1
                    local flyer = Library:Create("Frame", {
                        Parent = Library.Items; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                        AnchorPoint = vec2(0.5, 0.5); Size = dim_offset(UW * PX, UH * PX); ZIndex = 500;
                    })
                    Library:Create("UIScale", {Parent = flyer; Scale = scale})

                    local function ux(x, w)
                        return flip and (UW - x - w) or x
                    end

                    local rig = {flyer = flyer, scale = scale, deer = {}, half = UW * PX / 2}
                    rig.aura = glow(flyer, UW * PX / 2, UH * PX / 2, UW * PX + 130, GOLD, 0.82, 1, UH * PX + 110)

                    -- reins
                    box(flyer, dim_offset(ux(21, 82) * PX, 13 * PX), dim_offset(82 * PX, 2), rgb(236, 206, 120), 2)

                    local leadPal = {}
                    for k, v in pairs(PAL.deer) do
                        leadPal[k] = v
                    end
                    leadPal.N = rgb(255, 60, 72)

                    for i = 0, 2 do
                        local lead = i == 2
                        local pal = lead and leadPal or PAL.deer
                        local holder = Library:Create("Frame", {
                            Parent = flyer; Name = "\0"; BackgroundTransparency = 1; BorderSizePixel = 0;
                            Position = dim_offset(ux(36 + i * 25, 24) * PX, 0); Size = dim_offset(24 * PX, 21 * PX); ZIndex = 3;
                        })
                        sprite(holder, ART.deerBody, pal, {z = 2, flip = flip})
                        local legsA = sprite(holder, ART.deerLegsA, pal, {y = 15, z = 1, flip = flip})
                        local legsB = sprite(holder, ART.deerLegsB, pal, {y = 15, z = 1, flip = flip})
                        legsB.Visible = false
                        if lead then
                            rig.nose = glow(holder, (flip and 1.5 or 22.5) * PX, 7 * PX, 34, RED, 0.45, 3)
                        end
                        rig.deer[#rig.deer + 1] = {holder = holder, a = legsA, b = legsB, x = holder.Position.X.Offset, phase = i * 1.3}
                    end

                    sprite(flyer, ART.sleigh, PAL.sleigh, {x = ux(0, 30), y = 4, z = 4, flip = flip})

                    rig.ho = Library:Create("TextLabel", {
                        Parent = flyer; Name = "\0"; BackgroundTransparency = 1;
                        Position = dim_offset(ux(0, 34) * PX, -16); Size = dim_offset(34 * PX, 16);
                        Text = "Ho ho ho!"; TextSize = 16; TextColor3 = WHITE; TextTransparency = 1;
                        FontFace = font; ZIndex = 520;
                    })
                    Library:Create("UIStroke", {Parent = rig.ho; Color = INK; Thickness = 1; Transparency = 0.3})

                    return rig
                end

                fly = function()
                    if flying then return end
                    flying = true

                    local vp = Camera.ViewportSize
                    local dir = (rng:NextNumber() < 0.5) and 1 or -1
                    local rig = buildFlyer(dir)
                    local flyer, scale = rig.flyer, rig.scale
                    local baseY = rng:NextNumber(0.14, 0.7) * vp.Y
                    local amp = rng:NextNumber(30, 70)
                    local waves = rng:NextInteger(1, 2)
                    local margin = rig.half * scale + 70
                    local span = vp.X + margin * 2
                    local duration = rng:NextNumber(5.5, 7.5)
                    local loop = rng:NextNumber() < 0.35
                    local elapsed, nextSpark, nextGift, hoShown = 0, 0, 0.7, false

                    say("Look up!", 2.2)
                    wave(2.4)

                    while elapsed < duration and Win.Parent do
                        local dt = RunService.Heartbeat:Wait()
                        elapsed = elapsed + dt
                        local t = math.min(elapsed / duration, 1)
                        local x = (dir == 1) and (-margin + span * t) or (vp.X + margin - span * t)
                        local phase = t * math.pi * 2 * waves
                        local y = baseY + math.sin(phase) * amp
                        local slope = amp * math.pi * 2 * waves * math.cos(phase) / span
                        local rot = math.deg(math.atan(slope)) * dir

                        if loop and t > 0.42 and t < 0.62 then
                            local u = (t - 0.42) / 0.2
                            rot = rot + dir * 360 * (u * u * (3 - 2 * u))
                        elseif loop and t >= 0.62 then
                            rot = rot + dir * 360
                        end

                        flyer.Position = dim_offset(x, y)
                        flyer.Rotation = rot

                        for _, d in ipairs(rig.deer) do
                            local stride = math.floor(elapsed * 9 + d.phase) % 2 == 0
                            d.a.Visible = stride
                            d.b.Visible = not stride
                            d.holder.Position = dim_offset(d.x, math.sin(elapsed * 9 + d.phase) * 2.5)
                        end

                        setGlow(rig.nose, 0.4 + 0.25 * math.sin(elapsed * 9))
                        setGlow(rig.aura, 0.78 + 0.07 * math.sin(elapsed * 5))

                        if not hoShown and t > 0.15 then
                            hoShown = true
                            Library:Tween(rig.ho, {TextTransparency = 0}, TweenInfo.new(0.3))
                            task.delay(1.6, function()
                                if rig.ho.Parent then
                                    Library:Tween(rig.ho, {TextTransparency = 1}, TweenInfo.new(0.3))
                                end
                            end)
                        end

                        if elapsed >= nextSpark then
                            nextSpark = elapsed + 0.04
                            spark(x - dir * (rig.half - 10) * scale, y + rng:NextNumber(4, 26) * scale)
                        end

                        if elapsed >= nextGift then
                            nextGift = elapsed + rng:NextNumber(0.7, 1.1)
                            dropGift(x - dir * (rig.half - 30) * scale, y + 10 * scale)
                        end
                    end

                    flyer:Destroy()
                    flying = false
                end

                ---------------------------------------------------------------- one loop drives everything
                local clock = 0
                local nextChat, nextFly, nextComet = 8, rng:NextNumber(5, 8), rng:NextNumber(10, 20)

                local function lightLevel(l)
                    local mode, sp = state.lightMode, state.lightSpeed
                    if mode == "Steady" then
                        return 1
                    elseif mode == "Chase" then
                        local k = (clock * 5 * sp - l.i) % 5
                        if k < 1 then
                            return 1
                        elseif k < 2 then
                            return 0.5
                        end
                        return 0.1
                    elseif mode == "Wave" then
                        return 0.5 + 0.5 * math.sin(clock * 2.6 * sp - l.i * 0.5)
                    end
                    local v = 0.5 + 0.5 * math.sin(clock * l.rate * sp + l.phase)
                    return 0.12 + 0.88 * v * v
                end

                local decorAccum = 0
                Library:Connection(RunService.Heartbeat, function(dt)
                    clock = clock + dt
                    santa.clock = clock
                    -- the decorations update about 12 times a second instead of every frame, that is what made the menu laggy
                    decorAccum = decorAccum + dt
                    if decorAccum < 0.08 then return end
                    dt = decorAccum
                    decorAccum = 0
                    if not Win.Visible then return end

                    -- snow
                    if state.snow then
                        local wind = math.sin(clock * 0.23) * 0.012
                        for _, set in ipairs(flakeSets) do
                            local list = set.list
                            for i = 1, set.n do
                                local fl = list[i]
                                fl.t = fl.t + dt
                                fl.y = fl.y + fl.speed * dt
                                fl.x = fl.x + wind * fl.drift * dt
                                if fl.y > 1.03 then
                                    fl.y = -0.03
                                    fl.x = rng:NextNumber()
                                end
                                if fl.x > 1.03 then
                                    fl.x = -0.03
                                elseif fl.x < -0.03 then
                                    fl.x = 1.03
                                end
                                fl.obj.Position = dim2(fl.x + math.sin(fl.t) * fl.sway, 0, fl.y, 0)
                                if fl.spin ~= 0 then
                                    fl.obj.Rotation = fl.t * fl.spin
                                end
                            end
                        end

                        if clock >= nextComet then
                            nextComet = clock + rng:NextNumber(14, 30)
                            local sx, sy = rng:NextNumber(0.05, 0.6), rng:NextNumber(0.03, 0.3)
                            comet.Position = dim2(sx, 0, sy, 0)
                            comet.BackgroundTransparency = 0.1
                            comet.Visible = true
                            Library:Tween(comet, {Position = dim2(sx, 330, sy, 147)}, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
                            task.delay(0.5, function()
                                Library:Tween(comet, {BackgroundTransparency = 1}, TweenInfo.new(0.3))
                            end)
                        end
                    end

                    -- lights
                    for _, l in ipairs(lights) do
                        local v = state.lights and lightLevel(l) or 0.1
                        l.obj.BackgroundColor3 = l.dark:Lerp(l.col, v)
                        setGlow(l.halo, 1 - 0.62 * v)
                    end

                    for _, s in ipairs(stars) do
                        local v = 0.5 + 0.5 * math.sin(clock * 2.4 + s.phase)
                        local len = 14 + 24 * v
                        setGlow(s.glow, 0.72 - 0.4 * v)
                        s.h.Size = dim_offset(len, 2)
                        s.v.Size = dim_offset(2, len)
                        s.h.BackgroundTransparency = 0.85 - 0.6 * v
                        s.v.BackgroundTransparency = 0.85 - 0.6 * v
                    end

                    for _, g in ipairs(glints) do
                        local p = (clock - g.t0) / g.dur
                        if p >= 1 then
                            g.t0 = clock + rng:NextNumber(0.3, 2.6)
                            g.obj.Position = dim2(rng:NextNumber(0.03, 0.97), 0, 0, -rng:NextInteger(1, 7))
                            g.obj.Visible = false
                        elseif p > 0 then
                            local s = math.sin(math.pi * p) * 7
                            g.obj.Size = dim_offset(s, s)
                            g.obj.Visible = true
                        end
                    end

                    for _, row in ipairs(caneRows) do
                        row.obj.Position = dim_offset(row.shift - 24 + (clock * 14) % 24, row.obj.Position.Y.Offset)
                    end

                    -- Santa
                    if santa.rig then
                        local bob = math.floor(math.sin(clock * 2.2) * 1.5 + 0.5)
                        local hopT = (clock - santa.hop) / 0.38
                        local hop = (hopT > 0 and hopT < 1) and math.sin(math.pi * hopT) * 16 or 0
                        santa.rig.Position = dim_offset(36, 14 + bob - hop)

                        if clock >= santa.blinkAt then
                            santa.blinkEnd = clock + 0.13
                            santa.blinkAt = clock + rng:NextNumber(2.4, 6)
                        end
                        santa.blink.Visible = clock < santa.blinkEnd

                        local waving = clock < santa.waveEnd
                        local beat = math.floor(clock * 6) % 2 == 0
                        santa.armDown.Visible = not waving
                        santa.armUp1.Visible = waving and beat
                        santa.armUp2.Visible = waving and not beat

                        santa.mouth.Visible = clock < santa.talkEnd and math.floor(clock * 7) % 2 == 0
                        if santa.bubbleOn and clock >= santa.bubbleEnd then
                            santa.setBubble(false)
                        end
                        setGlow(santa.glow, 0.84 + 0.06 * math.sin(clock * 1.6))

                        if clock >= nextChat then
                            nextChat = clock + rng:NextNumber(7, 12)
                            if state.santa and not flying then
                                say(phrases[rng:NextInteger(1, #phrases)], 2.2)
                                if rng:NextNumber() < 0.6 then
                                    wave(2)
                                end
                            end
                        end
                    end

                    if window.Tweening then return end

                    -- these belong to the window itself, so they wait for the menu fade to finish
                    if Items.Glow then
                        Items.Glow.ImageColor3 = RED:Lerp(GREEN, 0.5 + 0.5 * math.sin(clock * 0.9))
                        Items.Glow.ImageTransparency = 0.4 + 0.13 * math.sin(clock * 1.8)
                    end
                    outer.ImageTransparency = 0.8 + 0.1 * math.sin(clock * 2.2)

                    local u = (clock * 0.3) % 3
                    local i = math.floor(u)
                    border.Color = cycle[i + 1]:Lerp(cycle[(i + 1) % 3 + 1], u - i)

                    if state.autoFly and not flying and clock >= nextFly then
                        nextFly = clock + state.flyInterval * rng:NextNumber(0.8, 1.2)
                        task.spawn(fly)
                    end
                end)

                ---------------------------------------------------------------- controls for the menu
                Library.Xmas = {
                    State = state,
                    SetSnow = function(on) state.snow = on == true; applyVisibility() end,
                    SetSnowAmount = function(percent) state.snowAmount = math.clamp((tonumber(percent) or 70) / 100, 0, 1); refreshFlakes() end,
                    SetLights = function(on) state.lights = on == true; applyVisibility() end,
                    SetLightMode = function(mode) if type(mode) == "string" then state.lightMode = mode end end,
                    SetLightSpeed = function(percent) state.lightSpeed = math.clamp((tonumber(percent) or 100) / 100, 0.1, 4) end,
                    SetTrees = function(on) state.trees = on == true; applyVisibility() end,
                    SetSanta = function(on) state.santa = on == true; applyVisibility() end,
                    SetAutoFly = function(on) state.autoFly = on == true; nextFly = clock + 3 end,
                    SetFlyInterval = function(seconds) state.flyInterval = math.max(4, tonumber(seconds) or 14) end,
                    Fly = function() if not flying then task.spawn(fly) end end,
                    Say = function(text) say(text or phrases[rng:NextInteger(1, #phrases)], 2.4); wave(2) end,
                }

                applyVisibility()
                Notifications:Create({Name = "Merry Christmas! Festive theme loaded"})
            end)

            if not ok then
                warn("[Christmas theme] decoration skipped: " .. tostring(err))
            end
        end
    --

    -- Notification Library
        function Notifications:RefreshNotifications() 
            local offset = 50
            
            for i, v in Notifications.Notifs do
                local Position = vec2(20, offset)
                Library:Tween(v, {Position = dim_offset(Position.X, Position.Y)}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
                offset += (v.AbsoluteSize.Y + 10)
            end

            return offset
        end
        
        function Notifications:FadeNotifs(path, is_fading)
            local fading = is_fading and 1 or 0 
            
            Library:Tween(path, {BackgroundTransparency = fading}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))

            for _, instance in path:GetDescendants() do 
                if not instance:IsA("GuiObject") then 
                    if instance:IsA("UIStroke") then
                        Library:Tween(instance, {Transparency = fading}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
                    end
        
                    continue
                end 
        
                if instance:IsA("TextLabel") then
                    Library:Tween(instance, {TextTransparency = fading}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
                elseif instance:IsA("Frame") then
                    Library:Tween(instance, {BackgroundTransparency = instance.Transparency and 0.6 and is_fading and 1 or 0.6}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
                end
            end
        end 
        
        function Notifications:Create(properties)
            local Cfg = {
                Name = properties.Name or properties.name or "This is a title!";
                Lifetime = properties.LifeTime or 3;
                
                Items = {};
                outline;
            }

            local Items = Cfg.Items; do 
                Items.Outline = Library:Create( "Frame" , {
                    Parent = Library.Items;
                    Name = "\0";
                    Position = dim2(0, 100, 0, 10);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundColor3 = themes.preset.inline
                });	Library:Themify(Items.Outline, "inline", "BackgroundColor3")
                
                Items.Inline = Library:Create( "Frame" , {
                    Parent = Items.Outline;
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.visible_backgrounds
                });	Library:Themify(Items.Inline, "visible_backgrounds", "BackgroundColor3")
                
                Library:Create( "UICorner" , {
                    Parent = Items.Inline
                });
                
                Items.Name = Library:Create( "TextLabel" , {
                    FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
                    TextColor3 = themes.preset.text_color;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = Cfg.Name;
                    Parent = Items.Inline;
                    Name = "\0";
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    ZIndex = 2;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });	Library:Themify(Items.Name, "text_color", "BackgroundColor3")
                
                Library:Create( "UIPadding" , {
                    PaddingTop = dim(0, 5);
                    PaddingBottom = dim(0, 5);
                    Parent = Items.Name;
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                Library:Create( "UICorner" , {
                    Parent = Items.Outline
                });                       
            end 
            
            local index = #Notifications.Notifs + 1
            Notifications.Notifs[index] = Items.Outline
            
            local offset = Notifications:RefreshNotifications()

            Items.Outline.Position = dim_offset(20, offset)

            Library:Tween(Items.Outline, {AnchorPoint = vec2(0, 0)}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))

            task.spawn(function()
                task.wait(Cfg.Lifetime)
                Notifications.Notifs[index] = nil
                Notifications:FadeNotifs(Items.Outline, true)
                Library:Tween(Items.Outline, {AnchorPoint = vec2(1, 0)}, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
                task.wait(1)
                Items.Outline:Destroy() 
            end)
        end

function Library:FestiveTab(Window)
    -- Festive tab: every control here drives the decorations live.
    local Xmas = Library.Xmas or {}
    local function festive(name, ...)
        local fn = Xmas[name]
        if fn then
            fn(...)
        end
    end

    local Festive = Window:Tab({Name = "Festive"})

    local Scene = Festive:Section({Name = "Scene", Side = "Left"})
    Scene:Toggle({Name = "Snowfall", Flag = "xmas_snow", Default = true, Callback = function(on) festive("SetSnow", on) end})
    Scene:Slider({Name = "Snow amount", Flag = "xmas_snow_amount", Min = 10, Max = 100, Default = 70, Suffix = "%", Callback = function(value) festive("SetSnowAmount", value) end})
    Scene:Toggle({Name = "Christmas trees", Flag = "xmas_trees", Default = true, Callback = function(on) festive("SetTrees", on) end})
    Scene:Toggle({Name = "Santa", Flag = "xmas_santa", Default = true, Callback = function(on) festive("SetSanta", on) end})

    local Lights = Festive:Section({Name = "Lights", Side = "Left"})
    Lights:Toggle({Name = "String lights", Flag = "xmas_lights", Default = true, Callback = function(on) festive("SetLights", on) end})
    Lights:Dropdown({Name = "Pattern", Flag = "xmas_light_mode", Options = {"Twinkle", "Chase", "Wave", "Steady"}, Default = "Twinkle", Callback = function(mode) festive("SetLightMode", mode) end})
    Lights:Slider({Name = "Speed", Flag = "xmas_light_speed", Min = 25, Max = 300, Default = 100, Suffix = "%", Callback = function(value) festive("SetLightSpeed", value) end})

    local Sleigh = Festive:Section({Name = "Sleigh", Side = "Right"})
    Sleigh:Button({Name = "Call the sleigh", Callback = function() festive("Fly") end})
    Sleigh:Button({Name = "Make Santa talk", Callback = function() festive("Say") end})
    Sleigh:Toggle({Name = "Automatic fly-bys", Flag = "xmas_auto_fly", Default = true, Callback = function(on) festive("SetAutoFly", on) end})
    Sleigh:Slider({Name = "Time between fly-bys", Flag = "xmas_fly_interval", Min = 6, Max = 60, Default = 14, Suffix = "s", Callback = function(value) festive("SetFlyInterval", value) end})
    Sleigh:Label({Name = "Tip: click Santa to call the sleigh"})
end

if getgenv().ChristmasAutoWindow ~= false then
    local Window = Library:Window({
        Prefix = "christmas.",
        Suffix = "update",
    })

    Library:FestiveTab(Window)
    Library:Configs(Window)
end

return Library, Flags

end
    SkidLib = LoadChristmasUI()
end
-- ===== Skid Hub menu for the Rivals features =====
-- The Rivals code below builds its menu with window:tab / column:section / section:toggle and so on.
-- These few functions answer those calls with Skid Hub (Christmas UI) widgets, so every feature keeps its own callbacks and flags.
local Library: any
local window: any
do
    local built = false
    local uid = 0

    local function ascii(text: any): string
        return (tostring(text or ""):gsub("[\128-\255]+", ""):gsub("^%s+", ""):gsub("%s+$", ""))
    end

    local function flagName(name: any): string
        uid += 1
        return tostring(uid) .. ":" .. tostring(name)
    end

    local function guarded(callback: any): any
        return function(...: any)
            if not built or type(callback) ~= "function" then
                return
            end
            local ok, problem = pcall(callback, ...)
            if not ok then
                warn("[Skid Rivals] " .. tostring(problem))
            end
        end
    end

    local function plain(callback: any): any
        return function(...: any)
            if type(callback) ~= "function" then
                return
            end
            local ok, problem = pcall(callback, ...)
            if not ok then
                warn("[Skid Rivals] " .. tostring(problem))
            end
        end
    end

    print("[Rivals] 2/4 creating the Skid Hub window")
    local skidWindow = SkidLib:Window({ Prefix = "skid.", Suffix = "rivals" })

    local Section = {}
    Section.__index = Section

    local function newSection(host: any): any
        return setmetatable({ Host = host }, Section)
    end

    local function wrapItem(item: any, section: any): any
        local wrapper: any = { Item = item, Section = section }
        function wrapper.colorpicker(self: any, options: any)
            local ok, picker = pcall(function()
                return item:Colorpicker({
                    Name = ascii(options.name),
                    Flag = flagName(options.name),
                    Color = options.color or Color3.new(1, 1, 1),
                    Callback = plain(options.callback),
                })
            end)
            return if ok then picker else nil
        end
        function wrapper.settings(self: any, _options: any)
            return section
        end
        function wrapper.set(self: any, value: any)
            pcall(item.Set, value)
        end
        function wrapper.keybind(self: any, options: any)
            return section:keybind(options)
        end
        return wrapper
    end

    function Section.toggle(self: any, options: any): any
        local item = self.Host:Toggle({
            Name = ascii(options.name),
            Flag = flagName(options.name),
            Default = options.default == true,
            Callback = plain(options.callback),
        })
        return wrapItem(item, self)
    end

    function Section.slider(self: any, options: any): any
        local item = self.Host:Slider({
            Name = ascii(options.name),
            Flag = flagName(options.name),
            Min = options.min or 0,
            Max = options.max or 100,
            Default = options.default or options.min or 0,
            Decimal = options.interval or 1,
            Suffix = tostring(options.suffix or ""),
            Callback = plain(options.callback),
        })
        return wrapItem(item, self)
    end

    function Section.dropdown(self: any, options: any): any
        local items = options.items or options.options or { "" }
        local item = self.Host:Dropdown({
            Name = ascii(options.name),
            Flag = flagName(options.name),
            Options = items,
            Default = options.default or items[1],
            Callback = plain(options.callback),
        })
        return wrapItem(item, self)
    end

    function Section.list(self: any, options: any): any
        local items = options.options or options.items or { "" }
        local item = self.Host:Dropdown({
            Name = ascii(options.name or "List"),
            Flag = flagName(options.flag or options.name or "list"),
            Options = items,
            Default = options.default or items[1],
            Callback = plain(options.callback),
        })
        local wrapper: any = wrapItem(item, self)
        wrapper.refresh_options = function(first: any, second: any)
            local list = if type(first) == "table" and second == nil then first else second
            if type(list) == "table" then
                pcall(item.RefreshOptions, list)
            end
        end
        return wrapper
    end

    function Section.label(self: any, options: any): any
        local item = self.Host:Label({ Name = ascii(if type(options) == "table" then (options.name or options.text) else options) })
        return wrapItem(item, self)
    end

    function Section.colorpicker(self: any, options: any): any
        local host = self.Host:Label({ Name = ascii(options.name) })
        local ok, picker = pcall(function()
            return host:Colorpicker({
                Name = ascii(options.name),
                Flag = flagName(options.name),
                Color = options.color or Color3.new(1, 1, 1),
                Callback = plain(options.callback),
            })
        end)
        return if ok then picker else nil
    end

    function Section.textbox(self: any, options: any): any
        local item = self.Host:Textbox({
            Name = ascii(options.name),
            Flag = flagName(options.name),
            PlaceHolder = ascii(options.placeholder or options.name or "Type here..."),
            Callback = plain(options.callback),
        })
        if type(options.default) == "string" and options.default ~= "" then
            pcall(item.Set, options.default)
        end
        return wrapItem(item, self)
    end

    function Section.button(self: any, options: any): any
        local item = self.Host:Button({
            Name = ascii(options.name),
            Callback = guarded(options.callback),
        })
        return wrapItem(item, self)
    end

    function Section.keybind(self: any, options: any): any
        -- The Skid Hub menu has its own Menu Bind in Settings.
        if options.name == "Menu Toggle Keybind" then
            return nil
        end
        local host = self.Host:Label({ Name = ascii(options.name) })
        local ok, item = pcall(function()
            return host:Keybind({
                Name = ascii(options.name),
                Flag = flagName(options.name),
                Key = options.default or options.key,
                Mode = options.mode or "Toggle",
                Callback = guarded(options.callback),
            })
        end)
        return if ok then wrapItem(item, self) else nil
    end

    function Section.seperator(self: any, _options: any) end
    Section.separator = Section.seperator

    -- tabs: every sub tab of a Rivals tab becomes sections of one Skid Hub tab, so the tab list stays short
    local sectionCount = 0
    local skidTabs: { [string]: any } = {}

    local function skidTabFor(name: string): any
        local key = ascii(name)
        local tab = skidTabs[key]
        if not tab then
            local title = key:sub(1, 1):upper() .. key:sub(2)
            tab = skidWindow:Tab({ Name = title })
            skidTabs[key] = tab
        end
        return tab
    end

    local function makeSubTab(tab: any, sub: string?): any
        local object: any = { Columns = 0 }
        function object.column(self: any, _options: any): any
            self.Columns += 1
            local side = if self.Columns % 2 == 1 then "Left" else "Right"
            local column: any = {}
            function column.section(_self: any, options: any): any
                -- spread the menu build over a few frames so the game does not freeze while loading
                sectionCount += 1
                if sectionCount % 4 == 0 then
                    task.wait()
                end
                local title = ascii(options.name)
                if sub and sub ~= "" then
                    title = ascii(sub) .. " - " .. title
                end
                return newSection(tab:Section({ Name = title, Side = side }))
            end
            return column
        end
        function object.section(self: any, options: any): any
            return self:column({}):section(options)
        end
        return object
    end

    window = {}
    function window.tab(_self: any, options: any): ...any
        local tab = skidTabFor(options.name or "main")
        local subs = options.tabs
        if type(subs) == "table" and #subs > 0 then
            local made: { any } = {}
            for _, sub in subs do
                table.insert(made, makeSubTab(tab, tostring(sub)))
            end
            return table.unpack(made)
        end
        return makeSubTab(tab, nil)
    end
    function window.seperator(_self: any, _options: any) end
    window.separator = window.seperator
    window.toggle_menu = function(visible: boolean)
        pcall(function()
            skidWindow.ToggleMenu(visible)
        end)
    end

    Library = setmetatable({
        notifications = {
            create_notification = function(_self: any, options: any)
                options = options or {}
                local text = ascii(options.name)
                local info = ascii(options.info)
                if info ~= "" then
                    text = text .. " - " .. info
                end
                pcall(function()
                    SkidLib.Notifications:Create({ Name = text, LifeTime = options.lifetime or 3 })
                end)
            end,
        },
        flags = {},
        update_theme = function(_self: any, theme: string, color: Color3)
            if built then
                pcall(function()
                    SkidLib:RefreshTheme(theme, color)
                end)
            end
        end,
        get_config = function(_self: any): string
            return SkidLib:GetConfig()
        end,
        load_config = function(_self: any, json: string)
            return SkidLib:LoadConfig(json)
        end,
        init_config = function(_self: any, _window: any)
            pcall(function()
                SkidLib:FestiveTab(skidWindow)
            end)
            pcall(function()
                SkidLib:Configs(skidWindow)
            end)
            -- the heaviest Christmas effects start off to keep the game smooth, they can be turned on in the Festive tab
            for _, flag in { "xmas_snow", "xmas_lights" } do
                local setter = SkidLib.ConfigFlags[flag]
                if setter then
                    pcall(setter, false)
                end
            end
            built = true
        end,
    }, {
        __index = function(_self: any, key: any)
            if key == "items" or key == "Items" then
                return SkidLib.Items
            end
            return nil
        end,
    })
    print("[Rivals] 3/4 window ready, building the menu")
end

-- Executors without a Drawing library: give the script inert drawing objects so the rest still runs (overlays stay invisible)
do
    local env = getgenv()
    local has = type(env.Drawing) == "table" and type(env.Drawing.new) == "function"
    if has then
        has = pcall(function()
            local probe = env.Drawing.new("Line")
            probe.Visible = false
            probe:Remove()
        end)
    end
    if not has then
        warn("[Rivals] this executor has no usable Drawing library, drawn overlays (FOV circle, tracers, ESP boxes) are disabled")
        env.Drawing = {
            Fonts = { UI = 0, System = 1, Plex = 2, Monospace = 3 },
            new = function()
                local object = {}
                function object.Remove() end
                function object.Destroy() end
                return setmetatable(object, { __newindex = function(t, k, v) rawset(t, k, v) end })
            end,
        }
    end
end
local __rivalsOk, __rivalsError = xpcall(function()
--!nocheck
--!nolint
local runUnlockAllCosmetics
if getgenv and type(getgenv) == "function" and getgenv().meow_cleanup then pcall(function() getgenv().meow_cleanup() end) end

local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players")
local RunService = cloneref and cloneref(game:GetService("RunService")) or game:GetService("RunService")
local Workspace = cloneref and cloneref(game:GetService("Workspace")) or game:GetService("Workspace")
local UserInputService = cloneref and cloneref(game:GetService("UserInputService")) or game:GetService("UserInputService")
local TweenService = cloneref and cloneref(game:GetService("TweenService")) or game:GetService("TweenService")
local SoundService = cloneref and cloneref(game:GetService("SoundService")) or game:GetService("SoundService")
local Lighting = cloneref and cloneref(game:GetService("Lighting")) or game:GetService("Lighting")
local TeleportService = cloneref and cloneref(game:GetService("TeleportService")) or game:GetService("TeleportService")
local HttpService = cloneref and cloneref(game:GetService("HttpService")) or game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

getgenv().meow_flags = getgenv().meow_flags or {}
local flags = getgenv().meow_flags

local meowState = {
    Destroyed = false,
    PriorityList = {},
    CustomSoundCache = {},
    ModDetectorChecked = {},
    CurrentTarget = nil,
    LastTargetPlayer = nil,
    LastMeleeAttack = 0,
    KnifeAt = 0,
    KnifeBurst = 0,
    IndicatorLabel = nil,
    IndicatorGui = nil,
    IndicatorFrame = nil,
    ManipulatedActive = false,
    DamageDealt = 0,
    DamageTaken = 0,
    LastHitmarkerTime = 0,

    TargetHudGui = nil,
    TargetHudFrame = nil,
    TargetHighlight = nil,
    TargetSnapline = nil,
    CrosshairLines = {},
    CrosshairOutlines = {},
    SilentFovCircle = nil,
    SilentFovOutline = nil,
    AimbotFovCircle = nil,
    TracerDrawings = {},
    OriginalCameraFov = nil,

    EspBoxes = {},
    ChamsHighlights = {},

    AppliedAdornments = {},
    AppliedSelectionBoxes = {},
    WeaponHighlight = nil,
    SavedPartProps = {},
    LastItemVisual = nil,

    OriginalSkybox = nil,
    ActiveSkybox = nil,
}

local fakePos = {
    Enabled           = false,
    Depth             = 5.8,
    WalkMode          = true,
    SurfaceCamera     = true,
    AutoNoclip        = true,
    AutoHandoff       = true,
    VisualizerEnabled = true,
    VisualizerColor   = Color3.fromRGB(0, 162, 255),
    Panic             = false,
    PanicMinX         = -5,
    PanicMaxX         = 5,
    PanicZ            = false,
    HideMeshes        = true,
    AnimationDesync   = true,
    ZeroVelocity      = true,
    CustomPitch       = 0,
    CustomYaw         = 0,
    InvertPitch       = false,
    DesyncMode        = "Position Desync V2",

    VirtualCF         = nil,
    LastMoveDir       = Vector3.zero,
    GhostBox          = nil,
    AnimTrack         = nil,
    OriginalParts     = nil,
    HandoffTicks      = 0,
    ClientCF          = nil,
    FakeCF            = nil,
}

local movementState = {
    WalkSpeedEnabled  = false,
    WalkSpeedMult     = 1.0,
    SlidingEnabled    = false,
    SlidingMult       = 1.0,
    NoclipEnabled     = false,
    FlightEnabled     = false,
    FlightSpeed       = 100,
    DoubleJump        = false,
    DoubleJumpHeight  = 1.0,
    LongJump          = false,
    LongJumpMode      = "Camera Look",
    LongJumpForce     = 150,
    LongJumpUpward    = 100,
    AutoStrafe        = false,
    AutoStrafeSpeed   = 50,
}

local staffDetectorState = {
    Enabled           = true,
    AutoHop           = false,
    AutoKick          = false,
    DetectedStaff     = {},
}

local function undergroundCaptureOriginal()
    local char = LocalPlayer and LocalPlayer.Character
    if not char then return end
    fakePos.OriginalParts = {}
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("Decal") then
            table.insert(fakePos.OriginalParts, { part = part, transparency = part.Transparency })
            if fakePos.HideMeshes then
                pcall(function() part.Transparency = 1 end)
            end
        end
    end
end

local function undergroundRestoreOriginal()
    if not fakePos.OriginalParts then return end
    for _, data in ipairs(fakePos.OriginalParts) do
        if data.part and data.part.Parent then
            pcall(function() data.part.Transparency = data.transparency end)
        end
    end
    fakePos.OriginalParts = nil
end

local function playAnimDesync()
    local char = LocalPlayer and LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if not fakePos.AnimTrack then
        pcall(function()
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://10714003221"
            local track = hum:LoadAnimation(anim)
            track:Play(0, 1, 0)
            track.TimePosition = 1.48
            fakePos.AnimTrack = track
        end)
    end
end

local function stopAnimDesync()
    if fakePos.AnimTrack then
        pcall(function()
            fakePos.AnimTrack:Stop()
            fakePos.AnimTrack:Destroy()
        end)
        fakePos.AnimTrack = nil
    end
end

local function updateGhostVisualizer()
    local coreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
    if fakePos.Enabled and fakePos.VisualizerEnabled and fakePos.VirtualCF and not meowState.Destroyed then
        if not fakePos.GhostBox or not fakePos.GhostBox.Parent then
            local box = Instance.new("BoxHandleAdornment")
            box.Name = "_MeowFakePosGhost"
            box.Size = Vector3.new(2, 5, 1)
            box.Color3 = fakePos.VisualizerColor or Color3.fromRGB(0, 162, 255)
            box.Transparency = 0.55
            box.AlwaysOnTop = true
            box.ZIndex = 5
            box.Adornee = workspace.Terrain
            pcall(function() box.Parent = coreGui end)
            fakePos.GhostBox = box
        end
        fakePos.GhostBox.CFrame = fakePos.VirtualCF
        fakePos.GhostBox.Color3 = fakePos.VisualizerColor or Color3.fromRGB(0, 162, 255)
    else
        if fakePos.GhostBox then
            pcall(function() fakePos.GhostBox:Destroy() end)
            fakePos.GhostBox = nil
        end
    end
end

local function set_position_desync(source, clientCF, serverCF)
    local genv = getgenv()
    genv.position_desync_source = source
    genv.client_position = typeof(clientCF) == "CFrame" and clientCF.Position or clientCF
    genv.server_position = typeof(serverCF) == "CFrame" and serverCF.Position or serverCF
    genv.v2_tp_pos = (source == "v2" and genv.server_position) or nil
    fakePos.ClientCF = clientCF
    fakePos.FakeCF = serverCF
end

local function clear_position_desync()
    local genv = getgenv()
    local char = LocalPlayer and LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local pos = hrp and hrp.Position
    genv.position_desync_source = nil
    genv.client_position = pos
    genv.server_position = pos
    genv.v2_tp_pos = nil
    fakePos.ClientCF = nil
    fakePos.FakeCF = nil
end

getgenv().set_position_desync = set_position_desync
getgenv().clear_position_desync = clear_position_desync

local function setFakePosition(state)
    if fakePos.Enabled == state then return end
    fakePos.Enabled = state
    flags.fake_position_enabled = state
    getgenv().FakePositionEnabled = state
    getgenv().HideUndergroundEnabled = state
    meowState.ManipulatedActive = state

    local char = LocalPlayer and LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    if state then
        if hrp then
            fakePos.VirtualCF = hrp.CFrame
        end
        if fakePos.HideMeshes then undergroundCaptureOriginal() end
        if fakePos.AnimationDesync then playAnimDesync() end

        pcall(function()
            RunService:UnbindFromRenderStep("FakePosCameraElevation")
        end)
        RunService:BindToRenderStep("FakePosCameraElevation", 201, function()
            if fakePos.Enabled and fakePos.SurfaceCamera and not meowState.Destroyed then
                local cam = workspace.CurrentCamera
                local depth = flags.fake_position_depth or fakePos.Depth or 5.8
                if cam and depth > 0 then
                    cam.CFrame = cam.CFrame + Vector3.new(0, depth, 0)
                end
            end
        end)
    else
        pcall(function()
            RunService:UnbindFromRenderStep("FakePosCameraElevation")
        end)
        undergroundRestoreOriginal()
        stopAnimDesync()
        updateGhostVisualizer()

        if hrp and fakePos.VirtualCF then
            pcall(function()
                if fakePos.ZeroVelocity then
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                end
                hrp.CFrame = fakePos.VirtualCF
            end)
        end
        fakePos.VirtualCF = nil
        fakePos.HandoffTicks = 0
        clear_position_desync()
    end
end

getgenv().SetFakePosition = setFakePosition
getgenv().ToggleFakePosition = function()
    setFakePosition(not fakePos.Enabled)
    return fakePos.Enabled
end
getgenv().SetFakePositionDepth = function(d)
    if type(d) == "number" then fakePos.Depth = d end
end
getgenv().SetFakePositionHideMesh = function(h)
    fakePos.HideMeshes = (h == true)
    if not fakePos.HideMeshes then
        undergroundRestoreOriginal()
    elseif fakePos.Enabled then
        undergroundCaptureOriginal()
    end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if UserInputService:GetFocusedTextBox() then return end
    local targetKey = flags.fake_position_keybind or Enum.KeyCode.X
    if input.KeyCode == targetKey then
        setFakePosition(not fakePos.Enabled)
        pcall(function()
            if Library and Library.notifications then
                Library.notifications:create_notification({
                    name = "Fake Position",
                    info = fakePos.Enabled and ("Enabled (" .. tostring(fakePos.Depth) .. " studs underground)") or "Disabled",
                    lifetime = 2
                })
            end
        end)
    end
end)

RunService.Heartbeat:Connect(function(dt)
    if not fakePos.Enabled or meowState.Destroyed then return end
    local char = LocalPlayer and LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if fakePos.HandoffTicks > 0 then
        fakePos.HandoffTicks = fakePos.HandoffTicks - 1
        if fakePos.VirtualCF then
            hrp.CFrame = fakePos.VirtualCF
            set_position_desync("handoff", fakePos.VirtualCF, hrp.CFrame)
        end
        return
    end

    if not fakePos.VirtualCF then
        fakePos.VirtualCF = hrp.CFrame
    end

    local cam = Workspace.CurrentCamera
    local camLook = cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1)
    local camYaw = math.atan2(-camLook.X, -camLook.Z)
    local surfaceRot = CFrame.Angles(0, camYaw, 0)

    if not fakePos.VirtualCF then
        fakePos.VirtualCF = CFrame.new(hrp.CFrame.Position) * surfaceRot
    end

    if fakePos.WalkMode then
        local moveDir = hum.MoveDirection
        if moveDir.Magnitude > 0 then
            local speed = hum.WalkSpeed * (movementState.WalkSpeedEnabled and movementState.WalkSpeedMult or 1)
            local deltaPos = moveDir * (speed * dt)
            fakePos.VirtualCF = CFrame.new(fakePos.VirtualCF.Position + deltaPos) * surfaceRot
        else
            fakePos.VirtualCF = CFrame.new(fakePos.VirtualCF.Position) * surfaceRot
        end
    else
        fakePos.VirtualCF = CFrame.new(fakePos.VirtualCF.Position) * surfaceRot
    end

    local depth = flags.fake_position_depth or fakePos.Depth or 5.8
    local undergroundPos = fakePos.VirtualCF.Position - Vector3.new(0, depth, 0)

    if fakePos.Panic then
        local minX = math.min(fakePos.PanicMinX, fakePos.PanicMaxX)
        local maxX = math.max(fakePos.PanicMinX, fakePos.PanicMaxX)
        local jx = minX + math.random() * (maxX - minX)
        local jz = fakePos.PanicZ and ((math.random() - 0.5) * (maxX - minX)) or 0
        undergroundPos = undergroundPos + Vector3.new(jx, 0, jz)
    end

    local pitchAngle = fakePos.InvertPitch and (fakePos.CustomPitch or 0) or 0
    local pitchCF = CFrame.Angles(math.rad(pitchAngle), math.rad(fakePos.CustomYaw or 0), 0)

    if fakePos.AutoNoclip then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then
                p.CanCollide = false
            end
        end
    end

    if fakePos.ZeroVelocity then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end

    hrp.CFrame = CFrame.new(undergroundPos) * surfaceRot * pitchCF

    set_position_desync("fake", fakePos.VirtualCF, hrp.CFrame)

    updateGhostVisualizer()
end)

RunService.Heartbeat:Connect(function()
    if not fakePos.Enabled or not fakePos.HideMeshes or meowState.Destroyed then return end
    if not fakePos.OriginalParts then return end
    for _, data in ipairs(fakePos.OriginalParts) do
        local part = data.part
        if part and part.Parent and part.Transparency ~= 1 then
            pcall(function() part.Transparency = 1 end)
        end
    end
end)

RunService.Stepped:Connect(function()
    if meowState.Destroyed then return end
    local char = LocalPlayer and LocalPlayer.Character
    if not char then return end

    if movementState.NoclipEnabled then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then
                p.CanCollide = false
            end
        end
    end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        if movementState.WalkSpeedEnabled and movementState.WalkSpeedMult > 1.0 then
            hum.WalkSpeed = 16 * movementState.WalkSpeedMult
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if not movementState.FlightEnabled or meowState.Destroyed then return end
    local char = LocalPlayer and LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local cam = Workspace.CurrentCamera
    local moveDir = Vector3.zero

    if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.new(0, 1, 0) end

    if moveDir.Magnitude > 0 then
        hrp.Velocity = moveDir.Unit * movementState.FlightSpeed
    else
        hrp.Velocity = Vector3.zero
    end
end)

UserInputService.JumpRequest:Connect(function()
    if meowState.Destroyed then return end
    local char = LocalPlayer and LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end

    if movementState.DoubleJump then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 50 * movementState.DoubleJumpHeight, hrp.Velocity.Z)
    end

    if movementState.LongJump then
        local cam = Workspace.CurrentCamera
        local dir = (movementState.LongJumpMode == "Camera Look" and cam and cam.CFrame.LookVector) or hrp.CFrame.LookVector
        hrp.Velocity = Vector3.new(dir.X * movementState.LongJumpForce, movementState.LongJumpUpward, dir.Z * movementState.LongJumpForce)
    end
end)

local MOD_KEYWORDS = { "mod", "admin", "staff", "owner", "developer", "tester", "creator", "contributor" }
local function checkStaffMember(player)
    if not staffDetectorState.Enabled or not player or player == LocalPlayer then return end
    task.spawn(function()
        pcall(function()
            local nameLower = player.Name:lower()
            local dispLower = (player.DisplayName or ""):lower()
            local isStaff = (player.UserId == game.CreatorId)

            if not isStaff then
                for _, kw in ipairs(MOD_KEYWORDS) do
                    if nameLower:find(kw) or dispLower:find(kw) then
                        isStaff = true
                        break
                    end
                end
            end

            if isStaff and not staffDetectorState.DetectedStaff[player.UserId] then
                staffDetectorState.DetectedStaff[player.UserId] = true
                local msg = "[Sleepy Hub] Staff / Mod detected: " .. player.Name .. " (" .. player.DisplayName .. ")"
                warn(msg)
                if Library and Library.notifications then
                    Library.notifications:create_notification({
                        name = "Staff Alert",
                        info = "Staff member detected: " .. player.Name,
                        lifetime = 8
                    })
                end
                if staffDetectorState.AutoHop then
                    pcall(function()
                        local ts = game:GetService("TeleportService")
                        ts:Teleport(game.PlaceId, LocalPlayer)
                    end)
                elseif staffDetectorState.AutoKick then
                    LocalPlayer:Kick("Preventive disconnect: Staff member joined")
                end
            end
        end)
    end)
end

Players.PlayerAdded:Connect(checkStaffMember)
task.defer(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then checkStaffMember(p) end
    end
end)

match_in_round = function()
    local char = LocalPlayer.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

local_fighter_alive = function()
    local char = LocalPlayer.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

status_target_name = function(target)
    if not target then return nil end
    if typeof(target) == "Instance" then
        if target:IsA("Player") then return target.DisplayName or target.Name end
        local pl = Players:GetPlayerFromCharacter(target)
        if pl then return pl.DisplayName or pl.Name end
        return target.Name
    elseif type(target) == "table" and target.Player then
        return target.Player.DisplayName or target.Player.Name
    end
    return tostring(target)
end

is_katana_user = function(model, player)
    local char = model or (player and player.Character)
    if not char then return false end
    if char:FindFirstChild("Katana") then return true end
    for _, t in ipairs(char:GetChildren()) do
        if t:IsA("Tool") and t.Name:lower():find("katana") then return true end
    end
    return false
end

manip_is_deflecting = function(fighter)
    if not fighter then return false end
    local char = (type(fighter) == "table" and fighter.Character) or (typeof(fighter) == "Instance" and fighter)
    if not char then return false end
    local katana = char:FindFirstChild("Katana")
    if katana and katana:FindFirstChild("Deflecting") and katana.Deflecting.Value == true then
        return true
    end
    return false
end

shield_blocks_shot = function(targetRoot, shooterPos)
    if not targetRoot then return false end
    local char = targetRoot.Parent
    if not char then return false end
    local shield = char:FindFirstChild("Riot Shield") or char:FindFirstChild("Shield")
    if not shield then return false end
    local targetLook = targetRoot.CFrame.LookVector
    local shotDir = (shooterPos - targetRoot.Position).Unit
    return targetLook:Dot(shotDir) < -0.2
end

ragebot_is_priority = function(player)
    if not player then return false end
    local name = typeof(player) == "Instance" and player.Name or tostring(player)
    return meowState.PriorityList[name:lower()] == true
end

ragebot_add_priority = function(player)
    if not player then return end
    local name = typeof(player) == "Instance" and player.Name or tostring(player)
    meowState.PriorityList[name:lower()] = true
end
getgenv()._Meow_AddPriority = ragebot_add_priority

silent_closest_hitbox = function(char)
    if not char then return nil end
    local mode = flags.target_hitbox or "Head"
    if mode == "Head" then
        return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    elseif mode == "HumanoidRootPart" or mode == "Torso" then
        return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    elseif mode == "Random" then
        local parts = {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}
        return char:FindFirstChild(parts[math.random(1, #parts)]) or char:FindFirstChild("HumanoidRootPart")
    end
    return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end
silent_closest_part = silent_closest_hitbox
targeting_silent_part = silent_closest_hitbox
target_aim_part = silent_closest_hitbox
random_hitpart_name = function()
    local p = {"Head", "HumanoidRootPart", "Torso", "UpperTorso"}
    return p[math.random(1, #p)]
end

get_target = function()
    local myChar = LocalPlayer.Character
    if not myChar then return nil end
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end

    local bestTarget = nil
    local bestScore = math.huge
    local method = flags.target_priority or "Lowest Health"
    local fovRadius = flags.fov_radius_smoothed or 120
    local center = Camera.ViewportSize / 2

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer and pl.Character then
            local char = pl.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local root = char:FindFirstChild("HumanoidRootPart")

            if hum and hum.Health > 0 and root and not char:FindFirstChildOfClass("ForceField") then
                if not (flags.riot_shield_check and shield_blocks_shot(root, myRoot.Position)) then
                    if not (flags.avoid_katana and manip_is_deflecting(char)) then
                        local scrPos, onScreen = Camera:WorldToViewportPoint(root.Position)
                        local fovDist = (Vector2.new(scrPos.X, scrPos.Y) - center).Magnitude

                        if not flags.silent_aim_enabled or fovDist <= fovRadius then
                            local dist = (root.Position - myRoot.Position).Magnitude
                            local health = hum.Health
                            local isPriority = ragebot_is_priority(pl)
                            local score = health

                            if method == "Distance" or method == "Closest Distance" then
                                score = dist
                            elseif method == "Crosshair" then
                                score = fovDist
                            elseif method == "FOV - Lowest Health" then
                                score = (health * 2) + fovDist
                            else
                                score = health
                            end

                            if isPriority then
                                score = score - 10000
                            end

                            if score < bestScore then
                                bestScore = score
                                bestTarget = {
                                    Player = pl,
                                    Character = char,
                                    Humanoid = hum,
                                    RootPart = root,
                                    HitPart = silent_closest_hitbox(char),
                                    Distance = dist,
                                    FOVDistance = fovDist,
                                }
                            end
                        end
                    end
                end
            end
        end
    end

    meowState.CurrentTarget = bestTarget
    if bestTarget then meowState.LastTargetPlayer = bestTarget.Player end
    return bestTarget
end

manip_set_filter = function(char) end
manip_probe = function(origin, dir, model, part)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    local res = Workspace:Raycast(origin, dir, rp)
    if not res then return 1 end
    if res.Instance and (res.Instance:IsDescendantOf(model) or res.Instance == part) then
        return 1
    end
    return 0
end
manip_resolve = function() return true end
manip_in_control = function() return flags.manip_result == true end
manip_is_underground = function() return hideUndergroundEnabled end

collect_drops = function(char, root)
    if not flags.ACO then return end
    local drops = Workspace:FindFirstChild("Drops") or Workspace:FindFirstChild("Debris") or Workspace
    for _, item in ipairs(drops:GetChildren()) do
        if item:IsA("BasePart") and (item.Name:find("Orb") or item.Name:find("Ammo") or item.Name:find("Drop")) then
            if (item.Position - root.Position).Magnitude <= 35 then
                pcall(function()
                    if firetouchinterest then
                        firetouchinterest(root, item, 0)
                        firetouchinterest(root, item, 1)
                    end
                end)
            end
        end
    end
end

anti_subspace_friendly = function(mine)
    if not mine then return true end
    local creator = mine:GetAttribute("Creator") or mine:FindFirstChild("Creator")
    if creator and tostring(creator.Value or creator) == LocalPlayer.Name then
        return true
    end
    return false
end

antiaim_extended_char = function(val)
    local ok, char = pcall(function() return utf8 and utf8.char and utf8.char(val or 1114111) or "" end)
    return ok and char or "\255"
end

antiaim_pitch = function(mode, custom)
    mode = mode or flags.antiaim_pitch or "Down"
    if flags.antiaim_hidehead then return -89 end
    if mode == "Down" then return -89
    elseif mode == "Up" then return 89
    elseif mode == "Jitter" or mode == "Up & Down" then return (math.random(1, 2) == 1 and 89 or -89)
    elseif mode == "Random" then return math.random(-89, 89)
    elseif mode == "Custom" then return custom or flags.antiaim_custom_pitch or 0
    elseif mode == "Zero" then return 0 end
    return -89
end

local aaSpinAngle = 0
local aaSwayAngle = 0
local aaSwayDir = 1
local aaJitterFlip = false

antiaim_yaw = function(mode, speed, jitterRange)
    mode = mode or flags.antiaim_yaw or "Spin"
    speed = speed or flags.antiaim_spin_speed or 15
    jitterRange = jitterRange or flags.antiaim_jitter_range or 45
    local dt = 1/60

    if mode == "Backwards" then return 180
    elseif mode == "Left" then return 90
    elseif mode == "Right" then return -90
    elseif mode == "Spin" then
        aaSpinAngle = (aaSpinAngle + (speed * 10 * dt)) % 360
        return aaSpinAngle
    elseif mode == "Sway" then
        aaSwayAngle = aaSwayAngle + (speed * 4 * dt * aaSwayDir)
        if math.abs(aaSwayAngle) > 60 then aaSwayDir = -aaSwayDir end
        return 180 + aaSwayAngle
    elseif mode == "Jitter" then
        aaJitterFlip = not aaJitterFlip
        return aaJitterFlip and (180 + jitterRange) or (180 - jitterRange)
    elseif mode == "Random" then
        return math.random(-180, 180)
    elseif mode == "Custom" then
        return flags.antiaim_custom_yaw or 0
    end
    return 180
end

set_position_desync = function() meowState.ManipulatedActive = true end
clear_position_desync = function() meowState.ManipulatedActive = false end

display_font_face = function(fontName)
    fontName = fontName or flags.esp_font or "MonoSpace"
    if fontName == "ProggyTiny" then return Enum.Font.Code
    elseif fontName == "MonoSpace" then return Enum.Font.RobotoMono
    elseif fontName == "Tahoma" then return Enum.Font.Gotham end
    return Enum.Font.Code
end
apply_display_font = function(label)
    if label and label:IsA("TextLabel") then
        label.Font = display_font_face()
    end
end

spawn_world_marker = function(pos)
    meowState.LastHitmarkerTime = os.clock()
    if not (flags.world_marker_enabled ~= false) or not pos then return end
    task.spawn(function()
        local size = flags.world_marker_size or 1.0
        local length = flags.world_marker_length or 1.0
        local thickness = flags.world_marker_thickness or 0.15
        local duration = flags.world_marker_duration or 0.6
        local growth = (flags.world_marker_growth ~= false) and 1.5 or 1.0
        local markerColor = flags.world_marker_color or Color3.fromRGB(255, 60, 60)

        local anchor = Instance.new("Part")
        anchor.Name = "MeowHitmarker"
        anchor.Anchored = true
        anchor.CanCollide = false
        anchor.CanQuery = false
        anchor.Transparency = 1
        anchor.Size = Vector3.new(0.1, 0.1, 0.1)
        anchor.Position = pos
        anchor.Parent = Workspace

        local bbg = Instance.new("BillboardGui")
        bbg.Adornee = anchor
        bbg.AlwaysOnTop = true
        bbg.Size = UDim2.fromOffset(25 * size, 25 * size)
        bbg.Parent = anchor

        local function makeArm(rot)
            local arm = Instance.new("Frame")
            arm.AnchorPoint = Vector2.new(0.5, 0.5)
            arm.Position = UDim2.fromScale(0.5, 0.5)
            arm.Size = UDim2.new(0, math.max(2, 8 * thickness), 0, math.max(6, 20 * length))
            arm.Rotation = rot
            arm.BackgroundColor3 = markerColor
            arm.BorderSizePixel = 0
            arm.Parent = bbg
            return arm
        end
        makeArm(45)
        makeArm(-45)

        local tw = TweenService:Create(bbg, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(25 * size * growth, 25 * size * growth)
        })
        tw:Play()
        task.delay(duration, function() pcall(function() anchor:Destroy() end) end)
    end)
end
damage_label = function(text, pos) spawn_world_marker(pos) end

local function handleHitDetected(targetName, partName, damage, weaponName, hitPosition)
    if flags.hit_logs_enabled then
        local formatStr = flags.hit_logs_format or "{NAME} hit in {PART} for {DMG} with {WEAPON}"
        local logMsg = formatStr:gsub("{NAME}", tostring(targetName or "Enemy"))
                               :gsub("{PART}", tostring(partName or "Torso"))
                               :gsub("{DMG}", tostring(damage or "0"))
                               :gsub("{WEAPON}", tostring(weaponName or "Weapon"))
        print("[Meow HitLog] " .. logMsg)
    end

    if hitPosition then
        spawn_world_marker(hitPosition)
        if meowState.TriggerBulletTracer then
            meowState.TriggerBulletTracer(hitPosition)
        end
    end

    if playEventSound then playEventSound("hit") end
    if damage and tonumber(damage) then
        meowState.DamageDealt = meowState.DamageDealt + tonumber(damage)
    end
end
getgenv()._Meow_TriggerHit = handleHitDetected

local HIT_SOUND_PRESETS = {
    ["Rust"] = "rbxassetid://1255040462",
    ["Skeet"] = "rbxassetid://5633695679",
    ["Bell"] = "rbxassetid://6534947240",
    ["Bonk"] = "rbxassetid://3997129949",
    ["Neverlose"] = "rbxassetid://6607204501",
    ["Bubble"] = "rbxassetid://6534947588",
}

local KILL_SOUND_PRESETS = {
    ["Oof"] = "rbxassetid://5143383166",
    ["Fatality"] = "rbxassetid://6607204928",
    ["Headshot"] = "rbxassetid://6534948092",
    ["Skeet"] = "rbxassetid://5633695679",
}

local function playRawSound(assetId, volume, pitch)
    if not assetId or assetId == "" then return end
    task.spawn(function()
        local s = Instance.new("Sound")
        s.SoundId = assetId
        s.Volume = volume or 1.0
        s.PlaybackSpeed = pitch or 1.0
        s.Parent = SoundService
        s:Play()
        s.Ended:Connect(function() s:Destroy() end)
        task.delay(5, function() if s and s.Parent then s:Destroy() end end)
    end)
end

playEventSound = function(eventType)
    local volume = flags.sound_volume or 1.0
    local pitch = flags.sound_pitch or 1.0

    if eventType == "hit" and (flags.hit_sound_enabled ~= false) then
        local preset = flags.hit_sound_preset or "Rust"
        local asset = HIT_SOUND_PRESETS[preset] or HIT_SOUND_PRESETS["Rust"]
        if preset == "Custom ID" and flags.hit_sound_custom_id then
            asset = flags.hit_sound_custom_id
        end
        if asset then playRawSound(asset, volume, pitch) end
    elseif eventType == "kill" and flags.kill_sound_enabled then
        local preset = flags.kill_sound_preset or "Fatality"
        local asset = KILL_SOUND_PRESETS[preset] or KILL_SOUND_PRESETS["Fatality"]
        if preset == "Custom ID" and flags.kill_sound_custom_id then
            asset = flags.kill_sound_custom_id
        end
        if asset then playRawSound(asset, volume, pitch) end
    elseif eventType == "death" and flags.death_sound_enabled then
        playRawSound(KILL_SOUND_PRESETS["Oof"], volume, pitch)
    end
end
getgenv()._Meow_PlayEventSound = playEventSound

local function ensureTargetHudGui()
    if meowState.TargetHudGui and meowState.TargetHudGui.Parent then return end
    pcall(function()
        local parent = (gethui and gethui()) or game:GetService("CoreGui")
        local sg = Instance.new("ScreenGui")
        sg.Name = "_MeowTargetHUD"
        sg.ResetOnSpawn = false
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        local frame = Instance.new("Frame")
        frame.Name = "HUDCard"
        frame.Size = UDim2.fromOffset(420, 136)
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.Position = UDim2.fromScale(0.5, 0.76)
        frame.BackgroundColor3 = Color3.fromRGB(15, 15, 17)
        frame.BorderSizePixel = 0
        frame.Visible = false
        frame.ZIndex = 120
        frame.Parent = sg

        local uisOuter = Instance.new("UIStroke")
        uisOuter.Color = Color3.fromRGB(0, 0, 0)
        uisOuter.Thickness = 1
        uisOuter.Parent = frame

        local nest1 = Instance.new("Frame")
        nest1.Position = UDim2.fromOffset(5, 5)
        nest1.Size = UDim2.new(1, -10, 1, -10)
        nest1.BackgroundTransparency = 1
        nest1.BorderSizePixel = 0
        nest1.ZIndex = 121
        nest1.Parent = frame

        local uisNest1 = Instance.new("UIStroke")
        uisNest1.Color = Color3.fromRGB(35, 35, 40)
        uisNest1.Thickness = 1
        uisNest1.Parent = nest1

        local content = Instance.new("Frame")
        content.Position = UDim2.fromOffset(5, 5)
        content.Size = UDim2.new(1, -10, 1, -10)
        content.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
        content.BorderSizePixel = 0
        content.ZIndex = 122
        content.Parent = nest1

        local uisContent = Instance.new("UIStroke")
        uisContent.Color = Color3.fromRGB(28, 28, 32)
        uisContent.Thickness = 1
        uisContent.Parent = content

        local dragging, dragStart, startPos
        frame.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = frame.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end)

        local slotPositions = {
            UDim2.fromOffset(10, 10),
            UDim2.fromOffset(10, 66),
            UDim2.new(1, -58, 0, 10),
            UDim2.new(1, -58, 0, 66),
        }

        local weaponSlots = {}
        for i = 1, 4 do
            local slotBox = Instance.new("Frame")
            slotBox.Name = "Slot" .. i
            slotBox.Position = slotPositions[i]
            slotBox.Size = UDim2.fromOffset(48, 48)
            slotBox.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
            slotBox.BorderSizePixel = 0
            slotBox.ZIndex = 124
            slotBox.Parent = content

            local sStroke = Instance.new("UIStroke")
            sStroke.Color = Color3.fromRGB(32, 32, 36)
            sStroke.Thickness = 1
            sStroke.Parent = slotBox

            local sImg = Instance.new("ImageLabel")
            sImg.Name = "Icon"
            sImg.AnchorPoint = Vector2.new(0.5, 0.5)
            sImg.Position = UDim2.fromScale(0.5, 0.5)
            sImg.Size = UDim2.fromScale(0.85, 0.85)
            sImg.BackgroundTransparency = 1
            sImg.ScaleType = Enum.ScaleType.Fit
            sImg.ImageColor3 = Color3.fromRGB(180, 185, 200)
            sImg.ImageTransparency = 0.4
            sImg.ZIndex = 125
            sImg.Parent = slotBox

            weaponSlots[i] = sImg
        end

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Name = "PlayerName"
        nameLbl.Position = UDim2.fromOffset(72, 10)
        nameLbl.Size = UDim2.new(1, -144, 0, 18)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.Text = "No Target"
        nameLbl.TextColor3 = Color3.fromRGB(240, 243, 255)
        nameLbl.TextSize = 14
        nameLbl.TextXAlignment = Enum.TextXAlignment.Center
        nameLbl.ZIndex = 125
        nameLbl.Parent = content

        local statsLbl = Instance.new("TextLabel")
        statsLbl.Name = "Stats"
        statsLbl.Position = UDim2.fromOffset(72, 30)
        statsLbl.Size = UDim2.new(1, -144, 0, 14)
        statsLbl.BackgroundTransparency = 1
        statsLbl.Font = Enum.Font.GothamMedium
        statsLbl.Text = 'level <font color="#00A2FF">N/A</font>  rank <font color="#00A2FF">N/A</font>  device <font color="#00A2FF">N/A</font>  streak <font color="#00A2FF">N/A</font>'
        statsLbl.RichText = true
        statsLbl.TextColor3 = Color3.fromRGB(160, 165, 180)
        statsLbl.TextSize = 10
        statsLbl.TextXAlignment = Enum.TextXAlignment.Center
        statsLbl.ZIndex = 125
        statsLbl.Parent = content

        local hpTrack = Instance.new("Frame")
        hpTrack.Name = "HealthTrack"
        hpTrack.Position = UDim2.fromOffset(72, 54)
        hpTrack.Size = UDim2.new(1, -144, 0, 16)
        hpTrack.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
        hpTrack.BorderSizePixel = 0
        hpTrack.ZIndex = 124
        hpTrack.Parent = content

        local hpTrackStroke = Instance.new("UIStroke")
        hpTrackStroke.Color = Color3.fromRGB(30, 30, 35)
        hpTrackStroke.Thickness = 1
        hpTrackStroke.Parent = hpTrack

        local hpFill = Instance.new("Frame")
        hpFill.Name = "Fill"
        hpFill.Size = UDim2.fromScale(1, 1)
        hpFill.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
        hpFill.BorderSizePixel = 0
        hpFill.ZIndex = 125
        hpFill.Parent = hpTrack

        local hpVal = Instance.new("TextLabel")
        hpVal.Name = "Value"
        hpVal.Size = UDim2.fromScale(1, 1)
        hpVal.BackgroundTransparency = 1
        hpVal.Font = Enum.Font.GothamBold
        hpVal.Text = "100 / 100"
        hpVal.TextColor3 = Color3.fromRGB(255, 255, 255)
        hpVal.TextSize = 10
        hpVal.ZIndex = 126
        hpVal.Parent = hpTrack

        local ratioTrack = Instance.new("Frame")
        ratioTrack.Name = "RatioTrack"
        ratioTrack.Position = UDim2.fromOffset(72, 78)
        ratioTrack.Size = UDim2.new(1, -144, 0, 14)
        ratioTrack.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
        ratioTrack.BorderSizePixel = 0
        ratioTrack.ZIndex = 124
        ratioTrack.Parent = content

        local rTrackStroke = Instance.new("UIStroke")
        rTrackStroke.Color = Color3.fromRGB(30, 30, 35)
        rTrackStroke.Thickness = 1
        rTrackStroke.Parent = ratioTrack

        local ratioFill = Instance.new("Frame")
        ratioFill.Name = "Fill"
        ratioFill.Size = UDim2.fromScale(0.5, 1)
        ratioFill.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
        ratioFill.BorderSizePixel = 0
        ratioFill.ZIndex = 125
        ratioFill.Parent = ratioTrack

        local ratioVal = Instance.new("TextLabel")
        ratioVal.Name = "Value"
        ratioVal.Size = UDim2.fromScale(1, 1)
        ratioVal.BackgroundTransparency = 1
        ratioVal.Font = Enum.Font.GothamBold
        ratioVal.Text = '<font color="#00A2FF">0 ▲</font>  <font color="#FF4560">0 ▼</font>'
        ratioVal.RichText = true
        ratioVal.TextColor3 = Color3.fromRGB(240, 240, 250)
        ratioVal.TextSize = 9.5
        ratioVal.ZIndex = 126
        ratioVal.Parent = ratioTrack

        sg.Parent = parent
        meowState.TargetHudGui = sg
        meowState.TargetHudSlots = weaponSlots
        meowState.TargetHudName = nameLbl
        meowState.TargetHudStats = statsLbl
        meowState.TargetHudHpFill = hpFill
        meowState.TargetHudHpVal = hpVal
        meowState.TargetHudRatioFill = ratioFill
        meowState.TargetHudRatioVal = ratioVal
        meowState.TargetHudFrame = frame
    end)
end

local function updateTargetVisuals()
    local target = meowState.CurrentTarget
    local hudEnabled = flags.target_hud or flags.target_hud_preview

    if hudEnabled then
        ensureTargetHudGui()
    end

    if meowState.TargetHudFrame then
        meowState.TargetHudFrame.Visible = hudEnabled and (target ~= nil or flags.target_hud_preview)
        if meowState.TargetHudFrame.Visible then
            local slots = meowState.TargetHudSlots or {}
            local nameLbl = meowState.TargetHudName
            local statsLbl = meowState.TargetHudStats
            local hpFill = meowState.TargetHudHpFill
            local hpVal = meowState.TargetHudHpVal
            local ratioFill = meowState.TargetHudRatioFill
            local ratioVal = meowState.TargetHudRatioVal

            if target and target.Player then
                local pl = target.Player
                if nameLbl then nameLbl.Text = pl.DisplayName or pl.Name end

                local level = "N/A"
                local streak = "N/A"
                local rank = "N/A"
                local device = "N/A"
                pcall(function()
                    local ls = pl:FindFirstChild("leaderstats")
                    if ls then
                        if ls:FindFirstChild("Level") then level = tostring(ls.Level.Value) end
                        if ls:FindFirstChild("Streak") then streak = tostring(ls.Streak.Value) end
                        if ls:FindFirstChild("Rank") then rank = tostring(ls.Rank.Value) end
                    end
                end)
                if statsLbl then
                    statsLbl.Text = string.format('level <font color="#00A2FF">%s</font>  rank <font color="#00A2FF">%s</font>  device <font color="#00A2FF">%s</font>  streak <font color="#00A2FF">%s</font>', level, rank, device, streak)
                end

                local hum = target.Humanoid
                if hum and hpFill and hpVal then
                    local hp = math.max(0, hum.Health)
                    local maxHp = math.max(1, hum.MaxHealth)
                    hpFill.Size = UDim2.fromScale(math.clamp(hp / maxHp, 0, 1), 1)
                    hpVal.Text = string.format("%d / %d", math.floor(hp), math.floor(maxHp))
                end

                pcall(function()
                    local rep = game:GetService("ReplicatedStorage")
                    local ItemLibrary = rep:FindFirstChild("Modules") and rep.Modules:FindFirstChild("ItemLibrary") and require(rep.Modules.ItemLibrary)
                    local weps = { "Assault Rifle", "Revolver", "Knife", "Medkit" }
                    local char = pl.Character
                    if char then
                        local tool = char:FindFirstChildOfClass("Tool")
                        if tool then weps[1] = tool.Name end
                    end
                    for i = 1, 4 do
                        local sImg = slots[i]
                        if sImg then
                            local wName = weps[i]
                            if ItemLibrary and ItemLibrary.Items and ItemLibrary.Items[wName] then
                                local itm = ItemLibrary.Items[wName]
                                local img = itm.ImageHighResolution or itm.Image
                                if type(img) == "string" and #img > 0 then
                                    sImg.Image = img
                                    sImg.ImageTransparency = 0.1
                                end
                            end
                        end
                    end
                end)
            elseif flags.target_hud_preview then
                if nameLbl then nameLbl.Text = "rage sahur" end
                if statsLbl then
                    statsLbl.Text = 'level <font color="#00A2FF">36</font>  rank <font color="#00A2FF">platinum 1</font>  device <font color="#00A2FF">virtualreality</font>  streak <font color="#00A2FF">3</font>'
                end
                if hpFill and hpVal then
                    hpFill.Size = UDim2.fromScale(70 / 150, 1)
                    hpVal.Text = "70 / 150"
                end
                if ratioVal then
                    ratioVal.Text = '<font color="#FF4560">49 ▲</font>  <font color="#FF4560">52 ▼</font>'
                end
                if ratioFill then
                    ratioFill.Size = UDim2.fromScale(49 / (49 + 52), 1)
                end
                pcall(function()
                    local rep = game:GetService("ReplicatedStorage")
                    local ItemLibrary = rep:FindFirstChild("Modules") and rep.Modules:FindFirstChild("ItemLibrary") and require(rep.Modules.ItemLibrary)
                    local previewWeps = { "Assault Rifle", "Revolver", "Knife", "Medkit" }
                    for i = 1, 4 do
                        local sImg = slots[i]
                        if sImg and ItemLibrary and ItemLibrary.Items and ItemLibrary.Items[previewWeps[i]] then
                            local itm = ItemLibrary.Items[previewWeps[i]]
                            local img = itm.ImageHighResolution or itm.Image
                            if type(img) == "string" and #img > 0 then
                                sImg.Image = img
                                sImg.ImageTransparency = 0.2
                            end
                        end
                    end
                end)
            end
        end
    end

    if flags.target_highlight and target and target.Character then
        if not meowState.TargetHighlight or not meowState.TargetHighlight.Parent then
            local hl = Instance.new("Highlight")
            hl.Name = "_MeowTargetHighlight"
            hl.Parent = (gethui and gethui()) or game:GetService("CoreGui")
            meowState.TargetHighlight = hl
        end
        local hl = meowState.TargetHighlight
        hl.Adornee = target.Character
        hl.OutlineColor = flags.target_highlight_outline or Color3.fromRGB(255, 60, 60)
        hl.FillColor = flags.target_highlight_fill or Color3.fromRGB(180, 30, 30)
        hl.OutlineTransparency = 0
        hl.FillTransparency = 0.5
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Enabled = true
    elseif meowState.TargetHighlight then
        meowState.TargetHighlight.Enabled = false
        meowState.TargetHighlight.Adornee = nil
    end

    if flags.target_snapline and target and target.HitPart then
        local scrPos, onScreen = Camera:WorldToViewportPoint(target.HitPart.Position)
        if onScreen then
            if not meowState.TargetSnapline then
                pcall(function()
                    meowState.TargetSnapline = Drawing.new("Line")
                end)
            end
            local line = meowState.TargetSnapline
            if line then
                line.From = Camera.ViewportSize / 2
                line.To = Vector2.new(scrPos.X, scrPos.Y)
                line.Color = flags.target_snapline_color or Color3.fromRGB(255, 80, 80)
                line.Thickness = 1.5
                line.Transparency = 1
                line.Visible = true
            end
        elseif meowState.TargetSnapline then
            meowState.TargetSnapline.Visible = false
        end
    elseif meowState.TargetSnapline then
        meowState.TargetSnapline.Visible = false
    end
end

local function spawnBulletTracer(fromPos, toPos)
    if not flags.bullet_tracers then return end
    pcall(function()
        local line = Drawing.new("Line")
        local shadow = flags.tracer_shadows and Drawing.new("Line") or nil
        local tracer = {
            line = line,
            shadow = shadow,
            from = fromPos,
            to = toPos,
            born = os.clock(),
            hold = flags.tracer_hold or 0.6,
            fade = flags.tracer_fade or 0.4,
            travel = flags.tracer_travel or 0.15,
            color = flags.tracer_color or Color3.fromRGB(120, 180, 255),
        }
        table.insert(meowState.TracerDrawings, tracer)
    end)
end

meowState.TriggerBulletTracer = function(toPos)
    local char = LocalPlayer.Character
    local fromPos = char and char:FindFirstChild("Head") and char.Head.Position or Camera.CFrame.Position
    if fromPos and toPos then
        spawnBulletTracer(fromPos, toPos)
    end
end

local function updateBulletTracers()
    local now = os.clock()
    for idx = #meowState.TracerDrawings, 1, -1 do
        local d = meowState.TracerDrawings[idx]
        local age = now - d.born
        local totalLife = d.hold + d.fade
        if age >= totalLife then
            pcall(function() d.line:Destroy() end)
            if d.shadow then pcall(function() d.shadow:Destroy() end) end
            table.remove(meowState.TracerDrawings, idx)
        else
            local travelPct = d.travel > 0 and math.clamp(age / d.travel, 0, 1) or 1
            local currentTo = d.from:Lerp(d.to, travelPct)

            local p1, on1 = Camera:WorldToViewportPoint(d.from)
            local p2, on2 = Camera:WorldToViewportPoint(currentTo)

            if (on1 or on2) and p1.Z > 0 and p2.Z > 0 then
                local alpha = 1
                if age > d.hold then
                    alpha = math.clamp(1 - ((age - d.hold) / d.fade), 0, 1)
                end

                d.line.From = Vector2.new(p1.X, p1.Y)
                d.line.To = Vector2.new(p2.X, p2.Y)
                d.line.Color = d.color
                d.line.Thickness = 2
                d.line.Transparency = alpha
                d.line.Visible = true

                if d.shadow then
                    d.shadow.From = Vector2.new(p1.X, p1.Y)
                    d.shadow.To = Vector2.new(p2.X, p2.Y)
                    d.shadow.Color = Color3.fromRGB(0, 0, 0)
                    d.shadow.Thickness = 4
                    d.shadow.Transparency = alpha * 0.5
                    d.shadow.Visible = true
                end
            else
                d.line.Visible = false
                if d.shadow then d.shadow.Visible = false end
            end
        end
    end
end

local function getHeldItemVisual()
    local char = LocalPlayer.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then return tool end
    end

    local fp = Workspace:FindFirstChild("FirstPerson")
    if fp then
        local prefix = LocalPlayer.Name .. " - "
        for _, child in ipairs(fp:GetChildren()) do
            if child.Name:sub(1, #prefix) == prefix then
                local iv = child:FindFirstChild("ItemVisual") or child
                if iv then return iv end
            end
        end
        for _, child in ipairs(fp:GetChildren()) do
            local iv = child:FindFirstChild("ItemVisual") or child
            if iv then return iv end
        end
    end

    local cam = Workspace.CurrentCamera
    if cam then
        local vms = cam:FindFirstChild("ViewModels") or Workspace:FindFirstChild("ViewModels") or cam:FindFirstChild("ViewModel")
        if vms then
            for _, child in ipairs(vms:GetChildren()) do
                local iv = child:FindFirstChild("ItemVisual") or child:FindFirstChild("Model") or child
                if iv then return iv end
            end
            return vms
        end

        for _, child in ipairs(cam:GetChildren()) do
            if child:IsA("Model") and child.Name ~= "IndicatorGui" then
                local p = child:FindFirstChildOfClass("BasePart")
                if p then return child end
            end
        end
    end

    return nil
end

local function restoreWeaponVisuals()
    if meowState.AppliedAdornments then
        for part, wire in pairs(meowState.AppliedAdornments) do
            pcall(function() wire:Destroy() end)
        end
        table.clear(meowState.AppliedAdornments)
    end

    if meowState.AppliedSelectionBoxes then
        for part, box in pairs(meowState.AppliedSelectionBoxes) do
            pcall(function() box:Destroy() end)
        end
        table.clear(meowState.AppliedSelectionBoxes)
    end

    if meowState.WeaponHighlight then
        pcall(function() meowState.WeaponHighlight:Destroy() end)
        meowState.WeaponHighlight = nil
    end

    if meowState.SavedPartProps then
        for part, orig in pairs(meowState.SavedPartProps) do
            pcall(function()
                if part and part.Parent then
                    part.Material = orig.Material
                    part.Color = orig.Color
                    part.Transparency = orig.Transparency
                end
            end)
        end
        table.clear(meowState.SavedPartProps)
    end
end

local MeowWireframe = {
    Enabled          = false,
    Color            = Color3.fromRGB(255, 255, 255),
    ColorMiddle      = Color3.fromRGB(0, 162, 255),
    Color2           = Color3.fromRGB(0, 162, 255),
    ColorMode        = "gradient",
    GradientAxis     = { "length", "height" },
    Transparency     = 0,
    Thickness        = 1,

    ArmEnabled       = false,
    ArmColor         = Color3.fromRGB(0, 162, 255),
    ArmColor2        = Color3.fromRGB(255, 255, 255),

    ActiveWires      = {},
    Connections      = {},
    PartCache        = {},
    CurrentGun       = nil,
    CurrentArms      = nil,
}

local MEOW_BOX_EDGES = {
    {1, 2}, {2, 4}, {4, 3}, {3, 1},
    {5, 6}, {6, 8}, {8, 7}, {7, 5},
    {1, 5}, {2, 6}, {3, 7}, {4, 8}
}

function MeowWireframe:GetColor(pct)
    local col1 = self.Color or Color3.fromRGB(255, 255, 255)
    local col2 = self.Color2 or Color3.fromRGB(0, 162, 255)
    local colMid = self.ColorMiddle or col1:Lerp(col2, 0.5)
    if pct <= 0.5 then
        return col1:Lerp(colMid, math.clamp(pct * 2, 0, 1))
    else
        return colMid:Lerp(col2, math.clamp((pct - 0.5) * 2, 0, 1))
    end
end

function MeowWireframe:GetDirection()
    local axis = self.GradientAxis or {"length"}
    local tbl = {}
    for _, a in ipairs(axis) do tbl[a] = true end
    local dx = (tbl.width and 1 or 0) - (tbl["reverse width"] and 1 or 0)
    local dy = (tbl.height and 1 or 0) - (tbl["reverse height"] and 1 or 0)
    local dz = (tbl.length and 1 or 0) - (tbl["reverse length"] and 1 or 0)
    return dx, dy, dz
end

function MeowWireframe:DrawGradient(wire, data)
    local pts = data.Points
    if not pts or #pts < 2 then return end

    local minP = data.Min or Vector3.new(-1, -1, -1)
    local maxP = data.Max or Vector3.new(1, 1, 1)
    local size = maxP - minP
    local dx, dy, dz = self:GetDirection()
    local totalD = math.abs(dx) + math.abs(dy) + math.abs(dz)

    local function getPct(p)
        if totalD == 0 then return 0.5 end
        local px = size.X > 0.0001 and (p.X - minP.X) / size.X or 0.5
        local py = size.Y > 0.0001 and (p.Y - minP.Y) / size.Y or 0.5
        local pz = size.Z > 0.0001 and (p.Z - minP.Z) / size.Z or 0.5
        local v = 0.5 + ((px - 0.5) * dx + (py - 0.5) * dy + (pz - 0.5) * dz) / totalD
        return math.clamp(v, 0, 1)
    end

    local segments = 6
    for i = 1, #pts, 2 do
        local p1 = pts[i]
        local p2 = pts[i + 1]
        local pct1 = getPct(p1)
        local pct2 = getPct(p2)
        local lastP = p1
        for s = 1, segments do
            local nextP = p1 + (p2 - p1) * (s / segments)
            local t = pct1 + (pct2 - pct1) * ((s - 0.5) / segments)
            wire.Color3 = self:GetColor(t)
            wire:AddLine(lastP, nextP)
            lastP = nextP
        end
    end
end

function MeowWireframe:Rebuild(wire, part)
    local size = part.Size
    local h = size * 0.5
    local corners = {
        Vector3.new(-h.X, -h.Y, -h.Z),
        Vector3.new( h.X, -h.Y, -h.Z),
        Vector3.new(-h.X,  h.Y, -h.Z),
        Vector3.new( h.X,  h.Y, -h.Z),
        Vector3.new(-h.X, -h.Y,  h.Z),
        Vector3.new( h.X, -h.Y,  h.Z),
        Vector3.new(-h.X,  h.Y,  h.Z),
        Vector3.new( h.X,  h.Y,  h.Z),
    }

    local points = {}
    for _, edge in ipairs(MEOW_BOX_EDGES) do
        table.insert(points, corners[edge[1]])
        table.insert(points, corners[edge[2]])
    end

    local data = {
        Points = points,
        Min    = -h,
        Max    = h,
    }

    wire:Clear()
    wire.Color3 = self.Color
    wire.Transparency = self.Transparency or 0
    wire.Thickness = self.Thickness or 1
    wire.AlwaysOnTop = true
    wire.ZIndex = 10

    if self.ColorMode == "gradient" then
        self:DrawGradient(wire, data)
    else
        wire:AddLines(points)
    end
end

function MeowWireframe:Draw(part)
    if self.ActiveWires[part] then return end
    local coreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
    local wire = Instance.new("WireframeHandleAdornment")
    wire.Name = "MeowWireframe"
    wire.ZIndex = 10
    wire.Thickness = self.Thickness or 1
    wire.AlwaysOnTop = true
    wire.Adornee = part
    pcall(function() wire.Parent = coreGui end)
    if not wire.Parent then
        pcall(function() wire.Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 0.5) end)
    end
    if not wire.Parent then
        wire.Parent = Camera
    end

    self:Rebuild(wire, part)

    self.ActiveWires[part] = {
        Wire             = wire,
        OrigTransparency = part.Transparency,
        Size             = part.Size,
    }

    part.Transparency = 1
end

function MeowWireframe:Watch(part)
    if self.Connections[part] then return end
    local conns = {}

    table.insert(conns, part:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
        if part.LocalTransparencyModifier >= 0.99 then
            self:Remove(part)
        else
            self:Draw(part)
        end
    end))

    table.insert(conns, part.Destroying:Connect(function()
        self:Remove(part)
    end))

    self.Connections[part] = conns
end

function MeowWireframe:Scan(container)
    if not container then return end
    for _, p in ipairs(container:GetDescendants()) do
        if p:IsA("BasePart") and p.Transparency < 1 then
            self:Watch(p)
            if p.LocalTransparencyModifier < 0.99 then
                self:Draw(p)
            end
        end
    end
end

function MeowWireframe:Remove(part)
    local entry = self.ActiveWires[part]
    if entry then
        pcall(function() entry.Wire:Destroy() end)
        self.ActiveWires[part] = nil
        if part.Parent then
            pcall(function() part.Transparency = entry.OrigTransparency or 0 end)
        end
    end
    if self.Connections[part] then
        for _, c in ipairs(self.Connections[part]) do pcall(function() c:Disconnect() end) end
        self.Connections[part] = nil
    end
end

function MeowWireframe:Clear()
    for part in pairs(self.ActiveWires) do
        self:Remove(part)
    end
    for part, conns in pairs(self.Connections) do
        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    end
    table.clear(self.ActiveWires)
    table.clear(self.Connections)
    self.CurrentGun = nil
    self.CurrentArms = nil
end

function MeowWireframe:GetGunModel()

    pcall(function()
        local fc = rawget(getgenv(), "FighterController")
        if fc and fc.LocalFighter and fc.LocalFighter.EquippedItem then
            local vm = fc.LocalFighter.EquippedItem.ViewModel
            if vm and vm.ItemModel then return vm.ItemModel end
        end
    end)

    local vms = Camera:FindFirstChild("ViewModels") or Workspace:FindFirstChild("ViewModels")
    if vms then
        for _, vm in ipairs(vms:GetChildren()) do
            local item = vm:FindFirstChild("ItemModel") or vm:FindFirstChild("ItemVisual") or vm:FindFirstChild("Weapon")
            if item then return item end
            if #vm:GetChildren() > 0 then return vm end
        end
    end

    local char = LocalPlayer and LocalPlayer.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    if tool then return tool end
    return nil
end

function MeowWireframe:GetArmsModel()
    local vms = Camera:FindFirstChild("ViewModels") or Workspace:FindFirstChild("ViewModels")
    if vms then
        for _, vm in ipairs(vms:GetChildren()) do
            local arms = vm:FindFirstChild("Arms") or vm:FindFirstChild("LeftArm") or vm:FindFirstChild("RightArm")
            if arms then return arms.Parent end
        end
    end
    return nil
end

function MeowWireframe:Update()
    if not self.Enabled and not self.ArmEnabled then
        if self.CurrentGun or self.CurrentArms then
            self:Clear()
        end
        return
    end

    if self.Enabled then
        local gun = self:GetGunModel()
        if gun ~= self.CurrentGun then
            if self.CurrentGun then
                for part in pairs(self.ActiveWires) do
                    if part:IsDescendantOf(self.CurrentGun) then self:Remove(part) end
                end
            end
            self.CurrentGun = gun
            if self.CurrentGun then
                self:Scan(self.CurrentGun)
            end
        end
    elseif self.CurrentGun then
        for part in pairs(self.ActiveWires) do
            if part:IsDescendantOf(self.CurrentGun) then self:Remove(part) end
        end
        self.CurrentGun = nil
    end

    if self.ArmEnabled then
        local arms = self:GetArmsModel()
        if arms ~= self.CurrentArms then
            if self.CurrentArms then
                for part in pairs(self.ActiveWires) do
                    if part:IsDescendantOf(self.CurrentArms) then self:Remove(part) end
                end
            end
            self.CurrentArms = arms
            if self.CurrentArms then
                self:Scan(self.CurrentArms)
            end
        end
    elseif self.CurrentArms then
        for part in pairs(self.ActiveWires) do
            if part:IsDescendantOf(self.CurrentArms) then self:Remove(part) end
        end
        self.CurrentArms = nil
    end

    for part, entry in pairs(self.ActiveWires) do
        if part.Parent and part.Size ~= entry.Size then
            entry.Size = part.Size
            self:Rebuild(entry.Wire, part)
        end
    end
end

getgenv().MeowWireframe = MeowWireframe

local function restoreWeaponVisuals()
    MeowWireframe:Clear()
    if meowState.WeaponHighlight then
        pcall(function() meowState.WeaponHighlight:Destroy() end)
        meowState.WeaponHighlight = nil
    end
    for part, props in pairs(meowState.SavedPartProps) do
        pcall(function()
            if part and part.Parent then
                part.Material = props.Material
                part.Color = props.Color
                part.Transparency = props.Transparency
            end
        end)
    end
    table.clear(meowState.SavedPartProps)
end

local function updateWeaponVisuals()

    MeowWireframe.Enabled     = flags.item_wireframe or false
    MeowWireframe.ArmEnabled  = flags.arm_appearance or false
    MeowWireframe.Color       = flags.wireframe_color or Color3.fromRGB(255, 255, 255)
    MeowWireframe.Color2      = flags.wireframe_color2 or Color3.fromRGB(0, 162, 255)
    MeowWireframe.ColorMiddle = (flags.wireframe_color or Color3.fromRGB(255, 255, 255)):Lerp(flags.wireframe_color2 or Color3.fromRGB(0, 162, 255), 0.5)
    MeowWireframe.Transparency = flags.item_chams_transparency or 0

    MeowWireframe:Update()

    local itemVisual = MeowWireframe:GetGunModel()
    if not itemVisual then return end

    local chamsEnabled = flags.item_chams
    local chamsMat = flags.item_chams_material or "ForceField"
    local chamsColor = flags.item_chams_color or Color3.fromRGB(0, 162, 255)
    local chamsTrans = flags.item_chams_transparency or 0.2

    if chamsEnabled and not MeowWireframe.Enabled then
        for _, part in ipairs(itemVisual:GetDescendants()) do
            if part:IsA("BasePart") then
                if not meowState.SavedPartProps[part] then
                    meowState.SavedPartProps[part] = {
                        Material     = part.Material,
                        Color        = part.Color,
                        Transparency = part.Transparency,
                    }
                end
                pcall(function()
                    if Enum.Material[chamsMat] then
                        part.Material = Enum.Material[chamsMat]
                    else
                        part.Material = Enum.Material.ForceField
                    end
                    part.Color = chamsColor
                    part.Transparency = chamsTrans
                end)
            end
        end
    end
end
local function initProceduralDrawings()
    for i = 1, 4 do
        local l = Drawing.new("Line")
        local o = Drawing.new("Line")
        table.insert(meowState.CrosshairLines, l)
        table.insert(meowState.CrosshairOutlines, o)
    end
    local dot = Drawing.new("Circle")
    dot.Filled = true
    dot.Visible = false
    meowState.CrosshairDot = dot

    local dotOut = Drawing.new("Circle")
    dotOut.Filled = false
    dotOut.Visible = false
    meowState.CrosshairDotOutline = dotOut

    local circ = Drawing.new("Circle")
    circ.Thickness = 1.5
    circ.NumSides = 64
    circ.Visible = false
    meowState.SilentFovCircle = circ

    local aCirc = Drawing.new("Circle")
    aCirc.Thickness = 1.5
    aCirc.NumSides = 64
    aCirc.Visible = false
    meowState.AimbotFovCircle = aCirc
end

local crosshairRotAngle = 0
local function updateCrosshair()
    if not flags.crosshair_enabled then
        for _, l in ipairs(meowState.CrosshairLines) do l.Visible = false end
        for _, o in ipairs(meowState.CrosshairOutlines) do o.Visible = false end
        if meowState.CrosshairDot then meowState.CrosshairDot.Visible = false end
        if meowState.CrosshairDotOutline then meowState.CrosshairDotOutline.Visible = false end
        return
    end

    local center = Camera.ViewportSize / 2
    local length = flags.crosshair_length or 14
    local offset = flags.crosshair_offset or 6
    local thickness = flags.crosshair_thickness or 2
    local col = flags.crosshair_color or Color3.fromRGB(0, 162, 255)

    if flags.crosshair_rainbow then
        local spd = (flags.crosshair_rainbow_speed or 2) * 0.1
        col = Color3.fromHSV((tick() * spd) % 1, 0.85, 1)
    end

    local rotSpeed = flags.crosshair_rotation_speed or 0
    local staticRot = flags.crosshair_rotation or 0
    local bounceSpeed = flags.crosshair_bounce_speed or 0
    local bounceAmp = flags.crosshair_bounce_amp or 0

    if rotSpeed > 0 then
        crosshairRotAngle = (crosshairRotAngle + (rotSpeed * 0.05)) % (math.pi * 2)
    end

    local currentOffset = offset
    if bounceSpeed > 0 and bounceAmp > 0 then
        currentOffset = offset + ((math.sin(tick() * bounceSpeed) + 1) / 2 * bounceAmp)
    end

    if flags.crosshair_hit_pulse and (os.clock() - meowState.LastHitmarkerTime < 0.16) then
        currentOffset = currentOffset + 6
    end

    if flags.crosshair_dot and meowState.CrosshairDot then
        local dot = meowState.CrosshairDot
        local dotOut = meowState.CrosshairDotOutline
        local dotSize = flags.crosshair_dot_size or 2.5
        local dotColor = flags.crosshair_dot_color or col

        dot.Position = center
        dot.Radius = dotSize
        dot.Color = dotColor
        dot.Visible = true

        if (flags.crosshair_outline ~= false) and dotOut then
            dotOut.Position = center
            dotOut.Radius = dotSize + 1.2
            dotOut.Thickness = 1.5
            dotOut.Color = Color3.fromRGB(0, 0, 0)
            dotOut.Visible = true
        elseif dotOut then
            dotOut.Visible = false
        end
    else
        if meowState.CrosshairDot then meowState.CrosshairDot.Visible = false end
        if meowState.CrosshairDotOutline then meowState.CrosshairDotOutline.Visible = false end
    end

    local totalAngleBase = crosshairRotAngle + math.rad(staticRot)

    for idx = 1, 4 do
        local line = meowState.CrosshairLines[idx]
        local out = meowState.CrosshairOutlines[idx]

        if flags.crosshair_t_shape and idx == 1 then
            if line then line.Visible = false end
            if out then out.Visible = false end
        else
            local angle = totalAngleBase + ((idx - 1) * (math.pi / 2))
            local dir = Vector2.new(math.cos(angle), math.sin(angle))
            local fromP = center + dir * currentOffset
            local toP = center + dir * (currentOffset + length)

            if line then
                line.From = fromP
                line.To = toP
                line.Thickness = thickness
                line.Color = col
                line.Visible = true
            end

            if out and (flags.crosshair_outline ~= false) then
                out.From = center + dir * math.max(0, currentOffset - 1)
                out.To = center + dir * (currentOffset + length + 1)
                out.Thickness = thickness + 2
                out.Color = Color3.fromRGB(0, 0, 0)
                out.Visible = true
            elseif out then
                out.Visible = false
            end
        end
    end
end

local fovSpinAngle = 0
local function updateFovCircles()
    local center = Camera.ViewportSize / 2

    local circ = meowState.SilentFovCircle
    if circ then
        if flags.silent_aim_visualise_range and flags.silent_aim_enabled then
            circ.Position = center
            circ.Radius = flags.fov_radius_smoothed or 120
            circ.Color = flags.fov_color or Color3.fromRGB(0, 162, 255)
            if flags.fov_spin_value then
                fovSpinAngle = (fovSpinAngle + ((flags.fov_rotation_speed or 10) * 0.005)) % 1
                circ.Color = Color3.fromHSV(fovSpinAngle, 0.8, 1)
            end
            circ.Filled = flags.fov_filled == true
            circ.Transparency = flags.fov_filled and 0.25 or 1
            circ.Visible = true
        else
            circ.Visible = false
        end
    end

    local aCirc = meowState.AimbotFovCircle
    if aCirc then
        if flags.aimbot_enabled and flags.aimbot_visualise_range then
            aCirc.Position = center
            aCirc.Radius = flags.aimbot_radius_smoothed or 90
            aCirc.Color = Color3.fromRGB(120, 180, 255)
            aCirc.Visible = true
        else
            aCirc.Visible = false
        end
    end
end

local function createEspEntry(player)
    local corners = {}
    for i = 1, 8 do
        local l = Drawing.new("Line")
        l.Visible = false
        corners[i] = l
    end
    return {
        Player = player,
        Box = Drawing.new("Square"),
        BoxOutline = Drawing.new("Square"),
        BoxFill = Drawing.new("Square"),
        BoxCorners = corners,
        HealthBar = Drawing.new("Square"),
        HealthBarOutline = Drawing.new("Square"),
        HealthNumber = Drawing.new("Text"),
        AmmoBar = Drawing.new("Square"),
        AmmoBarOutline = Drawing.new("Square"),
        Name = Drawing.new("Text"),
        Weapon = Drawing.new("Text"),
        Distance = Drawing.new("Text"),
        Rank = Drawing.new("Text"),
        Streak = Drawing.new("Text"),
        Deflecting = Drawing.new("Text"),
        HeadMarker = Drawing.new("Circle"),
        Tracer = Drawing.new("Line"),
        TracerOutline = Drawing.new("Line"),
    }
end

local function cleanEspEntry(entry)
    if not entry then return end
    pcall(function() entry.Box:Destroy() end)
    pcall(function() entry.BoxOutline:Destroy() end)
    pcall(function() entry.BoxFill:Destroy() end)
    if entry.BoxCorners then
        for _, l in ipairs(entry.BoxCorners) do
            pcall(function() l:Destroy() end)
        end
    end
    pcall(function() entry.HealthBar:Destroy() end)
    pcall(function() entry.HealthBarOutline:Destroy() end)
    pcall(function() entry.HealthNumber:Destroy() end)
    pcall(function() entry.AmmoBar:Destroy() end)
    pcall(function() entry.AmmoBarOutline:Destroy() end)
    pcall(function() entry.Name:Destroy() end)
    pcall(function() entry.Weapon:Destroy() end)
    pcall(function() entry.Distance:Destroy() end)
    pcall(function() entry.Rank:Destroy() end)
    pcall(function() entry.Streak:Destroy() end)
    pcall(function() entry.Deflecting:Destroy() end)
    pcall(function() entry.HeadMarker:Destroy() end)
    pcall(function() entry.Tracer:Destroy() end)
    pcall(function() entry.TracerOutline:Destroy() end)
end

local function formatEspSurround(text, surround)
    surround = surround or "None"
    if surround == "[]" then return "[" .. text .. "]"
    elseif surround == "()" then return "(" .. text .. ")"
    elseif surround == "<>" then return "<" .. text .. ">"
    elseif surround == "{}" then return "{" .. text .. "}"
    end
    return text
end

local function formatEspCase(text, tcase)
    tcase = tcase or "Standard"
    if tcase == "UPPERCASE" then return string.upper(text)
    elseif tcase == "lowercase" then return string.lower(text)
    end
    return text
end

local function updateEsp()
    if not flags.esp_enabled and not flags.esp_team_enabled then
        for _, entry in pairs(meowState.EspBoxes) do
            entry.Box.Visible = false
            entry.BoxOutline.Visible = false
            entry.BoxFill.Visible = false
            if entry.BoxCorners then
                for _, l in ipairs(entry.BoxCorners) do l.Visible = false end
            end
            entry.HealthBar.Visible = false
            entry.HealthBarOutline.Visible = false
            entry.HealthNumber.Visible = false
            entry.AmmoBar.Visible = false
            entry.AmmoBarOutline.Visible = false
            entry.Name.Visible = false
            entry.Weapon.Visible = false
            entry.Distance.Visible = false
            entry.Rank.Visible = false
            entry.Streak.Visible = false
            entry.Deflecting.Visible = false
            entry.HeadMarker.Visible = false
            entry.Tracer.Visible = false
            entry.TracerOutline.Visible = false
        end
        return
    end

    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local maxDist = flags.esp_max_distance or 1500

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer then
            local isTeammate = pl.Team ~= nil and pl.Team == LocalPlayer.Team
            if isTeammate and flags.esp_team_check and not flags.esp_team_enabled then
                local e = meowState.EspBoxes[pl]
                if e then
                    e.Box.Visible = false
                    e.BoxOutline.Visible = false
                    e.BoxFill.Visible = false
                    if e.BoxCorners then
                        for _, l in ipairs(e.BoxCorners) do l.Visible = false end
                    end
                    e.HealthBar.Visible = false
                    e.HealthBarOutline.Visible = false
                    e.HealthNumber.Visible = false
                    e.AmmoBar.Visible = false
                    e.AmmoBarOutline.Visible = false
                    e.Name.Visible = false
                    e.Weapon.Visible = false
                    e.Distance.Visible = false
                    e.Rank.Visible = false
                    e.Streak.Visible = false
                    e.Deflecting.Visible = false
                    e.HeadMarker.Visible = false
                    e.Tracer.Visible = false
                    e.TracerOutline.Visible = false
                end
                continue
            end

            local entry = meowState.EspBoxes[pl]
            if not entry then
                entry = createEspEntry(pl)
                meowState.EspBoxes[pl] = entry
            end

            local char = pl.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")

            if char and hum and hum.Health > 0 and root and myRoot then
                local dist = (root.Position - myRoot.Position).Magnitude
                if dist <= maxDist then
                    local scrPos, onScreen = Camera:WorldToViewportPoint(root.Position)
                    if onScreen then
                        local head = char:FindFirstChild("Head")
                        local headPos = head and Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.6, 0)) or scrPos
                        local footPos = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))

                        local boxHeight = math.abs(headPos.Y - footPos.Y)
                        local boxWidth = flags.esp_box_fit == "Static" and 50 or (boxHeight * 0.65)
                        local boxX = scrPos.X - (boxWidth / 2)
                        local boxY = headPos.Y

                        local showBox = isTeammate and flags.esp_team_boxes or (flags.esp_boxes ~= false and flags.esp_box ~= false)
                        local boxColor = isTeammate and (flags.esp_team_box_color or Color3.fromRGB(80, 180, 255)) or (flags.esp_box_color or Color3.fromRGB(255, 255, 255))
                        local boxStyle = flags.esp_box_style or "Corner"

                        if showBox and boxStyle == "Full" then
                            entry.BoxOutline.Position = Vector2.new(boxX - 1, boxY - 1)
                            entry.BoxOutline.Size = Vector2.new(boxWidth + 2, boxHeight + 2)
                            entry.BoxOutline.Color = Color3.fromRGB(0, 0, 0)
                            entry.BoxOutline.Thickness = 2.5
                            entry.BoxOutline.Visible = true

                            entry.Box.Position = Vector2.new(boxX, boxY)
                            entry.Box.Size = Vector2.new(boxWidth, boxHeight)
                            entry.Box.Color = boxColor
                            entry.Box.Thickness = 1.2
                            entry.Box.Visible = true

                            if entry.BoxCorners then
                                for _, l in ipairs(entry.BoxCorners) do l.Visible = false end
                            end
                        elseif showBox and boxStyle == "Corner" then
                            entry.Box.Visible = false
                            entry.BoxOutline.Visible = false
                            local clen = math.clamp(boxWidth * 0.25, 4, 18)
                            local c = entry.BoxCorners
                            if c and #c >= 8 then
                                c[1].From = Vector2.new(boxX, boxY)
                                c[1].To = Vector2.new(boxX + clen, boxY)
                                c[2].From = Vector2.new(boxX, boxY)
                                c[2].To = Vector2.new(boxX, boxY + clen)

                                c[3].From = Vector2.new(boxX + boxWidth, boxY)
                                c[3].To = Vector2.new(boxX + boxWidth - clen, boxY)
                                c[4].From = Vector2.new(boxX + boxWidth, boxY)
                                c[4].To = Vector2.new(boxX + boxWidth, boxY + clen)

                                c[5].From = Vector2.new(boxX, boxY + boxHeight)
                                c[5].To = Vector2.new(boxX + clen, boxY + boxHeight)
                                c[6].From = Vector2.new(boxX, boxY + boxHeight)
                                c[6].To = Vector2.new(boxX, boxY + boxHeight - clen)

                                c[7].From = Vector2.new(boxX + boxWidth, boxY + boxHeight)
                                c[7].To = Vector2.new(boxX + boxWidth - clen, boxY + boxHeight)
                                c[8].From = Vector2.new(boxX + boxWidth, boxY + boxHeight)
                                c[8].To = Vector2.new(boxX + boxWidth, boxY + boxHeight - clen)

                                for i = 1, 8 do
                                    c[i].Color = boxColor
                                    c[i].Thickness = 1.5
                                    c[i].Visible = true
                                end
                            end
                        else
                            entry.Box.Visible = false
                            entry.BoxOutline.Visible = false
                            if entry.BoxCorners then
                                for _, l in ipairs(entry.BoxCorners) do l.Visible = false end
                            end
                        end

                        if flags.esp_box_fill then
                            entry.BoxFill.Position = Vector2.new(boxX, boxY)
                            entry.BoxFill.Size = Vector2.new(boxWidth, boxHeight)
                            entry.BoxFill.Color = flags.esp_fill_color or Color3.fromRGB(0, 162, 255)
                            entry.BoxFill.Filled = true
                            entry.BoxFill.Transparency = 0.25
                            entry.BoxFill.Visible = true
                        else
                            entry.BoxFill.Visible = false
                        end

                        local showHp = isTeammate and flags.esp_team_health or (flags.esp_health_bars ~= false and flags.esp_health_bar ~= false)
                        local hpPct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        if showHp then
                            local barWidth = 3
                            local fillH = boxHeight * hpPct
                            local hpColor = flags.esp_health_color or Color3.fromRGB(0, 255, 120)
                            if flags.esp_health_mode == "Reactive" then
                                hpColor = Color3.fromRGB(math.floor(255 * (1 - hpPct)), math.floor(255 * hpPct), 40)
                            end

                            entry.HealthBarOutline.Position = Vector2.new(boxX - 6, boxY - 1)
                            entry.HealthBarOutline.Size = Vector2.new(barWidth + 2, boxHeight + 2)
                            entry.HealthBarOutline.Color = Color3.fromRGB(0, 0, 0)
                            entry.HealthBarOutline.Filled = true
                            entry.HealthBarOutline.Visible = true

                            entry.HealthBar.Position = Vector2.new(boxX - 5, boxY + (boxHeight - fillH))
                            entry.HealthBar.Size = Vector2.new(barWidth, fillH)
                            entry.HealthBar.Color = hpColor
                            entry.HealthBar.Filled = true
                            entry.HealthBar.Visible = true
                        else
                            entry.HealthBar.Visible = false
                            entry.HealthBarOutline.Visible = false
                        end

                        if flags.esp_health_number and showHp then
                            entry.HealthNumber.Text = tostring(math.floor(hum.Health))
                            entry.HealthNumber.Position = Vector2.new(boxX - 8, boxY + (boxHeight * (1 - hpPct)) - 5)
                            entry.HealthNumber.Size = 10
                            entry.HealthNumber.Color = flags.esp_hp_num_color or Color3.fromRGB(255, 255, 255)
                            entry.HealthNumber.Outline = true
                            entry.HealthNumber.Center = false
                            entry.HealthNumber.Visible = true
                        else
                            entry.HealthNumber.Visible = false
                        end

                        if flags.esp_ammo_bar then
                            local ammoPct = 0.75
                            pcall(function()
                                local tool = char:FindFirstChildOfClass("Tool")
                                if tool and tool:FindFirstChild("Ammo") then
                                    ammoPct = math.clamp(tool.Ammo.Value / (tool:FindFirstChild("MaxAmmo") and tool.MaxAmmo.Value or 30), 0, 1)
                                end
                            end)
                            entry.AmmoBarOutline.Position = Vector2.new(boxX - 1, boxY + boxHeight + 2)
                            entry.AmmoBarOutline.Size = Vector2.new(boxWidth + 2, 4)
                            entry.AmmoBarOutline.Color = Color3.fromRGB(0, 0, 0)
                            entry.AmmoBarOutline.Filled = true
                            entry.AmmoBarOutline.Visible = true

                            entry.AmmoBar.Position = Vector2.new(boxX, boxY + boxHeight + 3)
                            entry.AmmoBar.Size = Vector2.new(boxWidth * ammoPct, 2)
                            entry.AmmoBar.Color = flags.esp_ammo_color or Color3.fromRGB(0, 162, 255)
                            entry.AmmoBar.Filled = true
                            entry.AmmoBar.Visible = true
                        else
                            entry.AmmoBar.Visible = false
                            entry.AmmoBarOutline.Visible = false
                        end

                        local showName = isTeammate and flags.esp_team_names or (flags.esp_names ~= false and flags.esp_name ~= false)
                        if showName then
                            local rawName = flags.esp_display_names and pl.DisplayName or pl.Name
                            local formattedName = formatEspCase(rawName, flags.esp_text_case)
                            formattedName = formatEspSurround(formattedName, flags.esp_text_surround)
                            entry.Name.Text = formattedName
                            entry.Name.Position = Vector2.new(scrPos.X, boxY - (flags.esp_font_size or 13) - 2)
                            entry.Name.Center = true
                            entry.Name.Outline = true
                            entry.Name.Color = isTeammate and (flags.esp_team_name_color or Color3.fromRGB(80, 180, 255)) or (flags.esp_name_color or Color3.fromRGB(240, 240, 240))
                            entry.Name.Size = flags.esp_font_size or 13
                            entry.Name.Visible = true
                        else
                            entry.Name.Visible = false
                        end

                        local flagOffset = 0
                        local flagX = boxX + boxWidth + 4
                        local flagSize = flags.esp_flag_size or 10

                        if flags.esp_weapons ~= false and flags.esp_weapon ~= false then
                            local tool = char:FindFirstChildOfClass("Tool")
                            local wText = tool and tool.Name or "None"
                            wText = formatEspCase(wText, flags.esp_text_case)
                            entry.Weapon.Text = formatEspSurround(wText, flags.esp_flag_surround)
                            entry.Weapon.Position = Vector2.new(flagX, boxY + flagOffset)
                            entry.Weapon.Center = false
                            entry.Weapon.Outline = true
                            entry.Weapon.Color = flags.esp_weapon_color or Color3.fromRGB(220, 220, 220)
                            entry.Weapon.Size = flagSize
                            entry.Weapon.Visible = true
                            flagOffset = flagOffset + flagSize + 1
                        else
                            entry.Weapon.Visible = false
                        end

                        if flags.esp_distance ~= false then
                            local distText = tostring(math.floor(dist)) .. "m"
                            entry.Distance.Text = formatEspSurround(distText, flags.esp_flag_surround)
                            entry.Distance.Position = Vector2.new(flagX, boxY + flagOffset)
                            entry.Distance.Center = false
                            entry.Distance.Outline = true
                            entry.Distance.Color = flags.esp_dist_color or Color3.fromRGB(180, 180, 180)
                            entry.Distance.Size = flagSize
                            entry.Distance.Visible = true
                            flagOffset = flagOffset + flagSize + 1
                        else
                            entry.Distance.Visible = false
                        end

                        if flags.esp_rank then
                            local r = pl:GetAttribute("Rank") or pl:GetAttribute("RankName") or "Unranked"
                            entry.Rank.Text = formatEspSurround(tostring(r), flags.esp_flag_surround)
                            entry.Rank.Position = Vector2.new(flagX, boxY + flagOffset)
                            entry.Rank.Center = false
                            entry.Rank.Outline = true
                            entry.Rank.Color = flags.esp_rank_color or Color3.fromRGB(255, 215, 0)
                            entry.Rank.Size = flagSize
                            entry.Rank.Visible = true
                            flagOffset = flagOffset + flagSize + 1
                        else
                            entry.Rank.Visible = false
                        end

                        if flags.esp_streak then
                            local s = pl:GetAttribute("StatisticDuelsWinStreak") or pl:GetAttribute("WinStreak") or 0
                            entry.Streak.Text = formatEspSurround("WS: " .. tostring(s), flags.esp_flag_surround)
                            entry.Streak.Position = Vector2.new(flagX, boxY + flagOffset)
                            entry.Streak.Center = false
                            entry.Streak.Outline = true
                            entry.Streak.Color = flags.esp_streak_color or Color3.fromRGB(255, 100, 50)
                            entry.Streak.Size = flagSize
                            entry.Streak.Visible = true
                            flagOffset = flagOffset + flagSize + 1
                        else
                            entry.Streak.Visible = false
                        end

                        if flags.esp_deflecting then
                            local isDeflect = false
                            pcall(function()
                                isDeflect = char:GetAttribute("Deflecting") == true
                                    or char:GetAttribute("IsDeflecting") == true
                                    or char:FindFirstChild("DeflectEffect") ~= nil
                                    or char:FindFirstChild("Parry") ~= nil
                            end)
                            if isDeflect then
                                entry.Deflecting.Text = "[DEFLECTING]"
                                entry.Deflecting.Position = Vector2.new(flagX, boxY + flagOffset)
                                entry.Deflecting.Center = false
                                entry.Deflecting.Outline = true
                                entry.Deflecting.Color = flags.esp_deflect_color or Color3.fromRGB(255, 0, 150)
                                entry.Deflecting.Size = flagSize
                                entry.Deflecting.Visible = true
                                flagOffset = flagOffset + flagSize + 1
                            else
                                entry.Deflecting.Visible = false
                            end
                        else
                            entry.Deflecting.Visible = false
                        end

                        if flags.head_marker_enabled and head then
                            entry.HeadMarker.Position = Vector2.new(headPos.X, headPos.Y)
                            entry.HeadMarker.Radius = 4
                            entry.HeadMarker.Color = flags.head_marker_color or Color3.fromRGB(255, 50, 50)
                            entry.HeadMarker.Filled = flags.head_marker_filled == true
                            entry.HeadMarker.Thickness = 1.2
                            entry.HeadMarker.Visible = true
                        else
                            entry.HeadMarker.Visible = false
                        end

                        if flags.esp_tracers then
                            local origin = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                            if flags.esp_tracer_origin == "Center" then
                                origin = Camera.ViewportSize / 2
                            elseif flags.esp_tracer_origin == "Top" then
                                origin = Vector2.new(Camera.ViewportSize.X / 2, 0)
                            elseif flags.esp_tracer_origin == "Mouse" then
                                origin = UserInputService:GetMouseLocation()
                            end

                            local targetPos = Vector2.new(scrPos.X, footPos.Y)
                            if flags.esp_tracer_target == "Head" then
                                targetPos = Vector2.new(headPos.X, headPos.Y)
                            end

                            if flags.esp_tracer_outline then
                                entry.TracerOutline.From = origin
                                entry.TracerOutline.To = targetPos
                                entry.TracerOutline.Color = flags.esp_tracer_outline_color or Color3.fromRGB(0, 0, 0)
                                entry.TracerOutline.Thickness = (flags.esp_tracer_thickness or 1) + 2
                                entry.TracerOutline.Visible = true
                            else
                                entry.TracerOutline.Visible = false
                            end

                            entry.Tracer.From = origin
                            entry.Tracer.To = targetPos
                            entry.Tracer.Color = flags.esp_tracer_color or Color3.fromRGB(0, 162, 255)
                            entry.Tracer.Thickness = flags.esp_tracer_thickness or 1
                            entry.Tracer.Visible = true
                        else
                            entry.Tracer.Visible = false
                            entry.TracerOutline.Visible = false
                        end
                    else
                        entry.Box.Visible = false
                        entry.BoxOutline.Visible = false
                        entry.BoxFill.Visible = false
                        if entry.BoxCorners then
                            for _, l in ipairs(entry.BoxCorners) do l.Visible = false end
                        end
                        entry.HealthBar.Visible = false
                        entry.HealthBarOutline.Visible = false
                        entry.HealthNumber.Visible = false
                        entry.AmmoBar.Visible = false
                        entry.AmmoBarOutline.Visible = false
                        entry.Name.Visible = false
                        entry.Weapon.Visible = false
                        entry.Distance.Visible = false
                        entry.Rank.Visible = false
                        entry.Streak.Visible = false
                        entry.Deflecting.Visible = false
                        entry.HeadMarker.Visible = false
                        entry.Tracer.Visible = false
                        entry.TracerOutline.Visible = false
                    end
                else
                    entry.Box.Visible = false
                    entry.BoxOutline.Visible = false
                    entry.BoxFill.Visible = false
                    if entry.BoxCorners then
                        for _, l in ipairs(entry.BoxCorners) do l.Visible = false end
                    end
                    entry.HealthBar.Visible = false
                    entry.HealthBarOutline.Visible = false
                    entry.HealthNumber.Visible = false
                    entry.AmmoBar.Visible = false
                    entry.AmmoBarOutline.Visible = false
                    entry.Name.Visible = false
                    entry.Weapon.Visible = false
                    entry.Distance.Visible = false
                    entry.Rank.Visible = false
                    entry.Streak.Visible = false
                    entry.Deflecting.Visible = false
                    entry.HeadMarker.Visible = false
                    entry.Tracer.Visible = false
                    entry.TracerOutline.Visible = false
                end
            else
                entry.Box.Visible = false
                entry.BoxOutline.Visible = false
                entry.BoxFill.Visible = false
                if entry.BoxCorners then
                    for _, l in ipairs(entry.BoxCorners) do l.Visible = false end
                end
                entry.HealthBar.Visible = false
                entry.HealthBarOutline.Visible = false
                entry.HealthNumber.Visible = false
                entry.AmmoBar.Visible = false
                entry.AmmoBarOutline.Visible = false
                entry.Name.Visible = false
                entry.Weapon.Visible = false
                entry.Distance.Visible = false
                entry.Rank.Visible = false
                entry.Streak.Visible = false
                entry.Deflecting.Visible = false
                entry.HeadMarker.Visible = false
                entry.Tracer.Visible = false
                entry.TracerOutline.Visible = false
            end
        end
    end
end

local function updateChams()
    if not flags.chams_enabled then
        for _, hl in pairs(meowState.ChamsHighlights) do hl.Enabled = false end
        return
    end

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer and pl.Character then
            local hl = meowState.ChamsHighlights[pl]
            if not hl or not hl.Parent then
                hl = Instance.new("Highlight")
                hl.Name = "_MeowChams"
                hl.Parent = (gethui and gethui()) or game:GetService("CoreGui")
                meowState.ChamsHighlights[pl] = hl
            end

            hl.Adornee = pl.Character
            hl.FillColor = flags.chams_color or Color3.fromRGB(0, 162, 255)
            hl.OutlineColor = flags.chams_color or Color3.fromRGB(255, 255, 255)
            hl.FillTransparency = flags.chams_fill_transparency or 0.4
            hl.OutlineTransparency = flags.chams_outline_transparency or 0
            hl.DepthMode = (flags.chams_depth_mode == "Occluded") and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
            hl.Enabled = true
        end
    end
end

local originalLightingProps = {
    Ambient              = Lighting.Ambient,
    OutdoorAmbient       = Lighting.OutdoorAmbient,
    FogColor             = Lighting.FogColor,
    FogStart             = Lighting.FogStart,
    FogEnd               = Lighting.FogEnd,
    Brightness           = Lighting.Brightness,
    ClockTime            = Lighting.ClockTime,
    GlobalShadows        = Lighting.GlobalShadows,
    ShadowSoftness       = Lighting.ShadowSoftness,
    ExposureCompensation = Lighting.ExposureCompensation,
    Technology           = Lighting.Technology,
}

local SKYBOX_PRESETS = {
    ["GreenHaze"] = {
        SunAngularSize = 0,
        SkyboxUp = "rbxassetid://160193458", SkyboxDn = "rbxassetid://160193466",
        SkyboxFt = "rbxassetid://160193461", SkyboxBk = "rbxassetid://160193404",
        SkyboxLf = "rbxassetid://160193469", SkyboxRt = "rbxassetid://160193463"
    },
    ["Space2"] = {
        StarCount = 3000, SunAngularSize = 11, MoonAngularSize = 20,
        SkyboxUp = "rbxassetid://11844053742", SkyboxDn = "rbxassetid://11844069700",
        SkyboxFt = "rbxassetid://11844067209", SkyboxBk = "rbxassetid://11844076072",
        SkyboxLf = "rbxassetid://11844063543", SkyboxRt = "rbxassetid://11844058446"
    },
    ["PinkMountains"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://160188588", SkyboxDn = "rbxassetid://160188614",
        SkyboxFt = "rbxassetid://160188609", SkyboxBk = "rbxassetid://160188495",
        SkyboxLf = "rbxassetid://160188589", SkyboxRt = "rbxassetid://160188597"
    },
    ["Valentines"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://11427771954", SkyboxDn = "rbxassetid://11427770685",
        SkyboxFt = "rbxassetid://11427769401", SkyboxBk = "rbxassetid://11427769401",
        SkyboxLf = "rbxassetid://11427769401", SkyboxRt = "rbxassetid://11427769401"
    },
    ["PinkArt"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://79190209626172", SkyboxDn = "rbxassetid://78865378050055",
        SkyboxFt = "rbxassetid://104560113223878", SkyboxBk = "rbxassetid://71607054149497",
        SkyboxLf = "rbxassetid://80395333901607", SkyboxRt = "rbxassetid://87570388049514"
    },
    ["PurplePlanet"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://16262366016", SkyboxDn = "rbxassetid://16262358026",
        SkyboxFt = "rbxassetid://16262360469", SkyboxBk = "rbxassetid://16262356578",
        SkyboxLf = "rbxassetid://16262362003", SkyboxRt = "rbxassetid://16262363873"
    },
    ["Blizzard"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://16653228333", SkyboxDn = "rbxassetid://16653222701",
        SkyboxFt = "rbxassetid://16653224051", SkyboxBk = "rbxassetid://16653221738",
        SkyboxLf = "rbxassetid://16653225849", SkyboxRt = "rbxassetid://16653227200"
    },
    ["Winter"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://155674931", SkyboxDn = "rbxassetid://155674246",
        SkyboxFt = "rbxassetid://155657609", SkyboxBk = "rbxassetid://155657655",
        SkyboxLf = "rbxassetid://155657671", SkyboxRt = "rbxassetid://155657619"
    },
    ["FlamingSunset"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://415688354", SkyboxDn = "rbxassetid://415688193",
        SkyboxFt = "rbxassetid://415688242", SkyboxBk = "rbxassetid://415688378",
        SkyboxLf = "rbxassetid://415688310", SkyboxRt = "rbxassetid://415688274"
    },
    ["Mountains"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://15359412677", SkyboxDn = "rbxassetid://15359411132",
        SkyboxFt = "rbxassetid://15359412131", SkyboxBk = "rbxassetid://15359410490",
        SkyboxLf = "rbxassetid://15359411633", SkyboxRt = "rbxassetid://15359417656"
    },
    ["FPSBoost"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://11457548274", SkyboxDn = "rbxassetid://11457548274",
        SkyboxFt = "rbxassetid://11457548274", SkyboxBk = "rbxassetid://11457548274",
        SkyboxLf = "rbxassetid://11457548274", SkyboxRt = "rbxassetid://11457548274"
    },
    ["AestheticMountains"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11,
        SkyboxUp = "rbxassetid://15470207755", SkyboxDn = "rbxassetid://15470151245",
        SkyboxFt = "rbxassetid://15470200128", SkyboxBk = "rbxassetid://15470198023",
        SkyboxLf = "rbxassetid://15470202648", SkyboxRt = "rbxassetid://15470204862"
    },
    ["BetterNight3"] = {
        StarCount = 500, SunAngularSize = 21, MoonAngularSize = 1.5,
        SkyboxUp = "rbxassetid://2670644331", SkyboxDn = "rbxassetid://2670643365",
        SkyboxFt = "rbxassetid://2670643214", SkyboxBk = "rbxassetid://2670643994",
        SkyboxLf = "rbxassetid://2670643070", SkyboxRt = "rbxassetid://2670644173"
    },
    ["Galaxy2"] = {
        StarCount = 500, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://14164405298", SkyboxDn = "rbxassetid://14164386126",
        SkyboxFt = "rbxassetid://14164389230", SkyboxBk = "rbxassetid://14164368678",
        SkyboxLf = "rbxassetid://14164398493", SkyboxRt = "rbxassetid://14164402782"
    },
    ["Aesthetic3"] = {
        StarCount = 500, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://151165227", SkyboxDn = "rbxassetid://151165197",
        SkyboxFt = "rbxassetid://151165224", SkyboxBk = "rbxassetid://151165214",
        SkyboxLf = "rbxassetid://151165191", SkyboxRt = "rbxassetid://151165206"
    },
    ["PurpleSpace"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://15983964246", SkyboxDn = "rbxassetid://15983966825",
        SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://15983968922",
        SkyboxLf = "rbxassetid://15983967420", SkyboxRt = "rbxassetid://15983966246"
    },
    ["Pink"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://271077958", SkyboxDn = "rbxassetid://271077243",
        SkyboxFt = "rbxassetid://271042556", SkyboxBk = "rbxassetid://271042516",
        SkyboxLf = "rbxassetid://271042310", SkyboxRt = "rbxassetid://271042467"
    },
    ["PurpleNight"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://5084576400", SkyboxDn = "rbxassetid://5260653793",
        SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://5260808177",
        SkyboxLf = "rbxassetid://5260800833", SkyboxRt = "rbxassetid://5260800833"
    },
    ["Flame"] = {
        StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://6286790025", SkyboxDn = "rbxassetid://6286782353",
        SkyboxFt = "rbxassetid://6286784186", SkyboxBk = "rbxassetid://6286780109",
        SkyboxLf = "rbxassetid://6286785801", SkyboxRt = "rbxassetid://6286788245"
    },
    ["Galaxy3"] = {
        StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://14543371676", SkyboxDn = "rbxassetid://14543358958",
        SkyboxFt = "rbxassetid://14543257810", SkyboxBk = "rbxassetid://14543264135",
        SkyboxLf = "rbxassetid://14543275895", SkyboxRt = "rbxassetid://14543280890"
    },
    ["Storm"] = {
        SunAngularSize = 0, MoonAngularSize = 0,
        SkyboxUp = "rbxassetid://1618913654", SkyboxDn = "rbxassetid://1618913943",
        SkyboxFt = "rbxassetid://1618913244", SkyboxBk = "rbxassetid://1618912481",
        SkyboxLf = "rbxassetid://1618912849", SkyboxRt = "rbxassetid://1618911568"
    },
    ["Vaporwave"] = {
        SkyboxUp = "rbxassetid://14164405298", SkyboxDn = "rbxassetid://14164386126",
        SkyboxFt = "rbxassetid://14164389230", SkyboxBk = "rbxassetid://14164368678",
        SkyboxLf = "rbxassetid://14164398493", SkyboxRt = "rbxassetid://14164402782"
    },
    ["Deep Space"] = {
        SkyboxUp = "rbxassetid://15983964246", SkyboxDn = "rbxassetid://15983966825",
        SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://15983968922",
        SkyboxLf = "rbxassetid://15983967420", SkyboxRt = "rbxassetid://15983966246"
    },
    ["Synthwave"] = {
        SkyboxUp = "rbxassetid://16642401907", SkyboxDn = "rbxassetid://16642397027",
        SkyboxBk = "rbxassetid://16642396302", SkyboxFt = "rbxassetid://16642398372",
        SkyboxLf = "rbxassetid://16642399309", SkyboxRt = "rbxassetid://16642400745"
    },
    ["Purple Nebula"] = {
        SkyboxUp = "rbxassetid://5084576400", SkyboxDn = "rbxassetid://5260653793",
        SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://5260808177",
        SkyboxLf = "rbxassetid://5260800833", SkyboxRt = "rbxassetid://5260800833"
    },
    ["Night Sky"] = {
        SkyboxUp = "rbxassetid://2670644331", SkyboxDn = "rbxassetid://2670643365",
        SkyboxFt = "rbxassetid://2670643214", SkyboxBk = "rbxassetid://2670643994",
        SkyboxLf = "rbxassetid://2670643070", SkyboxRt = "rbxassetid://2670644173"
    },
    ["Red Galaxy"] = {
        SkyboxUp = "rbxassetid://14365019327", SkyboxDn = "rbxassetid://14365023350",
        SkyboxBk = "rbxassetid://14365019002", SkyboxFt = "rbxassetid://14365018399",
        SkyboxLf = "rbxassetid://14365018705", SkyboxRt = "rbxassetid://14365018143"
    },
    ["Sunset"] = {
        SkyboxUp = "rbxassetid://415688354", SkyboxDn = "rbxassetid://415688193",
        SkyboxBk = "rbxassetid://415688378", SkyboxFt = "rbxassetid://415688242",
        SkyboxLf = "rbxassetid://415688310", SkyboxRt = "rbxassetid://415688274"
    }
}

local function applySkybox(name)
    if not flags.world_skybox_enabled then
        if meowState.ActiveSkybox then
            pcall(function() meowState.ActiveSkybox:Destroy() end)
            meowState.ActiveSkybox = nil
        end
        if meowState.OriginalSkybox then
            pcall(function() meowState.OriginalSkybox.Parent = Lighting end)
        end
        return
    end

    local preset = SKYBOX_PRESETS[name]
    if not preset then return end

    if not meowState.ActiveSkybox or not meowState.ActiveSkybox.Parent then
        local oldSky = Lighting:FindFirstChildOfClass("Sky")
        if oldSky and oldSky.Name ~= "_MeowSky" then
            meowState.OriginalSkybox = oldSky
            oldSky.Parent = nil
        end
        local newSky = Instance.new("Sky")
        newSky.Name = "_MeowSky"
        newSky.Parent = Lighting
        meowState.ActiveSkybox = newSky
    end

    local sky = meowState.ActiveSkybox
    for prop, val in pairs(preset) do
        pcall(function() sky[prop] = val end)
    end
end

local strippedTextures = {}
local function updateNoTextures()
    if flags.world_no_textures then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("Texture") or obj:IsA("Decal") then
                if not strippedTextures[obj] then
                    strippedTextures[obj] = obj.Transparency
                    obj.Transparency = 1
                end
            end
        end
    elseif next(strippedTextures) ~= nil then
        for obj, origTrans in pairs(strippedTextures) do
            if obj and obj.Parent then
                pcall(function() obj.Transparency = origTrans end)
            end
        end
        table.clear(strippedTextures)
    end
end

local function updateWorldLighting(dt)

    if flags.lighting_ambient_enabled then
        Lighting.Ambient = flags.lighting_ambient_color or Color3.fromRGB(150, 150, 150)
    elseif originalLightingProps.Ambient then
        Lighting.Ambient = originalLightingProps.Ambient
    end

    if flags.lighting_outdoor_ambient_enabled then
        Lighting.OutdoorAmbient = flags.lighting_outdoor_ambient_color or Color3.fromRGB(120, 120, 140)
    elseif originalLightingProps.OutdoorAmbient then
        Lighting.OutdoorAmbient = originalLightingProps.OutdoorAmbient
    end

    if flags.lighting_brightness_enabled then
        Lighting.Brightness = flags.lighting_brightness_value or 2
    elseif originalLightingProps.Brightness then
        Lighting.Brightness = originalLightingProps.Brightness
    end

    if flags.lighting_clocktime_enabled then
        Lighting.ClockTime = flags.lighting_clocktime_value or 14
    elseif flags.world_sky_autorotate then
        local spd = (flags.world_sky_rotate_speed or 100) / 100
        Lighting.ClockTime = (Lighting.ClockTime + (dt * spd)) % 24
    elseif originalLightingProps.ClockTime then
        Lighting.ClockTime = originalLightingProps.ClockTime
    end

    if flags.lighting_fog_enabled then
        Lighting.FogColor = flags.lighting_fog_color or Color3.fromRGB(160, 160, 180)
        Lighting.FogStart = flags.lighting_fog_start or 0
        Lighting.FogEnd   = flags.lighting_fog_end or 1000
    elseif flags.world_no_fog then
        Lighting.FogStart = 0
        Lighting.FogEnd   = 1000000
    elseif originalLightingProps.FogColor then
        Lighting.FogColor = originalLightingProps.FogColor
        Lighting.FogStart = originalLightingProps.FogStart
        Lighting.FogEnd   = originalLightingProps.FogEnd
    end

    if flags.lighting_shadows_enabled ~= nil then
        Lighting.GlobalShadows = flags.lighting_shadows_enabled
        if flags.lighting_shadow_softness then
            Lighting.ShadowSoftness = flags.lighting_shadow_softness
        end
    end

    if flags.lighting_exposure_enabled then
        Lighting.ExposureCompensation = flags.lighting_exposure_value or 0
    elseif originalLightingProps.ExposureCompensation then
        Lighting.ExposureCompensation = originalLightingProps.ExposureCompensation
    end

    if flags.lighting_technology_enabled and flags.lighting_technology then
        pcall(function()
            if Enum.Technology[flags.lighting_technology] then
                Lighting.Technology = Enum.Technology[flags.lighting_technology]
            end
        end)
    end

    if flags.color_correction_enabled then
        local cc = Lighting:FindFirstChild("_MeowColorCorrection")
        if not cc then
            cc = Instance.new("ColorCorrectionEffect")
            cc.Name = "_MeowColorCorrection"
            cc.Parent = Lighting
        end
        cc.TintColor  = flags.cc_tint_color or Color3.fromRGB(255, 255, 255)
        cc.Saturation = flags.cc_saturation or 0
        cc.Contrast   = flags.cc_contrast or 0
        cc.Brightness = flags.cc_brightness or 0
        cc.Enabled    = true
    else
        local cc = Lighting:FindFirstChild("_MeowColorCorrection")
        if cc then cc.Enabled = false end
    end

    if flags.atmosphere_enabled then
        local atm = Lighting:FindFirstChild("_MeowAtmosphere")
        if not atm then
            atm = Instance.new("Atmosphere")
            atm.Name = "_MeowAtmosphere"
            atm.Parent = Lighting
        end
        atm.Color   = flags.atmosphere_color or Color3.fromRGB(199, 170, 107)
        atm.Decay   = flags.atmosphere_decay or Color3.fromRGB(106, 112, 125)
        atm.Density = flags.atmosphere_density or 0.3
        atm.Haze    = flags.atmosphere_haze or 1
        atm.Glare   = flags.atmosphere_glare or 0
    else
        local atm = Lighting:FindFirstChild("_MeowAtmosphere")
        if atm then pcall(function() atm:Destroy() end) end
    end

    updateNoTextures()

    if flags.anti_flash then
        pcall(function()
            local fb = Lighting:FindFirstChild("Flashbang") or Camera:FindFirstChild("Flashbang")
            if fb then fb:Destroy() end
        end)
    end
    if flags.anti_shake then
        pcall(function()
            local shake = Camera:FindFirstChild("CameraShake") or Camera:FindFirstChild("Shake")
            if shake then shake:Destroy() end
        end)
    end
end

local PagesModule
local ItemLibModule
pcall(function()
    local ps = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 0.5)
    if ps and ps:FindFirstChild("Modules") then
        local uiMod = ps.Modules:FindFirstChild("UserInterface")
        if uiMod and uiMod:FindFirstChild("Pages") then
            PagesModule = require(uiMod.Pages)
        end
    end
end)
pcall(function()
    local rep = game:GetService("ReplicatedStorage")
    if rep:FindFirstChild("Modules") and rep.Modules:FindFirstChild("ItemLibrary") then
        ItemLibModule = require(rep.Modules.ItemLibrary)
    end
end)

local autoLoadoutFinished = false
local function runAutoLoadout()
    if not flags.auto_loadout_enabled then return end
    if not PagesModule or not PagesModule.PageSystem then return end

    local currentPage = PagesModule.PageSystem.CurrentPage
    if currentPage and currentPage.Name == "PickWeapons" then
        local slotMap = {
            Primary   = 1,
            Secondary = 2,
            Melee     = 3,
            Utility   = 4,
        }
        local weaponChoices = {
            Primary   = flags.auto_loadout_primary or "Assault Rifle",
            Secondary = flags.auto_loadout_secondary or "Handgun",
            Melee     = flags.auto_loadout_melee or "Fists",
            Utility   = flags.auto_loadout_utility or "Grenade",
        }

        for slotName, weaponName in pairs(weaponChoices) do
            local slotId = slotMap[slotName]
            if slotId and weaponName then
                local oldId = getthreadidentity and getthreadidentity() or 7
                if type(setthreadidentity) == "function" then pcall(function() setthreadidentity(2) end) end
                if currentPage and type(currentPage.PickWeapon) == "function" then pcall(function() currentPage:PickWeapon(slotId, weaponName) end) end
                if type(setthreadidentity) == "function" then pcall(function() setthreadidentity(oldId) end) end
            end
        end

        if flags.auto_loadout_finish and not autoLoadoutFinished then
            autoLoadoutFinished = true
            task.spawn(function()
                task.wait(0.12)
                pcall(function() currentPage:Finish() end)
            end)
        end
    else
        autoLoadoutFinished = false
    end
end

local function runAutoQueue()
    if not flags.auto_queue_enabled then return end
    if not PagesModule or not PagesModule.PageSystem then return end

    local currentPage = PagesModule.PageSystem.CurrentPage
    if currentPage and currentPage.Name == "GameOver" then
        pcall(function()
            if currentPage.PlayAgain then
                currentPage:PlayAgain()
            elseif currentPage.Queue then
                currentPage:Queue()
            end
        end)
    end
end

local function runBunnyHop()
    if not movementState.BHopEnabled then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.FloorMaterial ~= Enum.Material.Air then
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end

local function runSpoofers()
    if flags.status_spoof_enabled and flags.status_spoof_value then
        pcall(function()
            LocalPlayer:SetAttribute("PlayerStatus", flags.status_spoof_value)
        end)
    end
end

local function runCombatAimbot()
    if not flags.aimbot_enabled or not flags.aimbot_active then return end
    local target = get_target()
    if target and target.HitPart then
        local camPos = Camera.CFrame.Position
        local targetPos = target.HitPart.Position
        local targetCFrame = CFrame.new(camPos, targetPos)
        local smooth = flags.aimbot_smooth_step or 6
        Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 1 / smooth)
    end
end

local function runMeleeAura()
    if not flags.knife_rage then return end
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end

    local now = os.clock()
    if now - meowState.LastMeleeAttack < 0.12 then return end

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer and pl.Character then
            local root = pl.Character:FindFirstChild("HumanoidRootPart")
            local hum = pl.Character:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then
                local dist = (root.Position - myRoot.Position).Magnitude
                if dist <= (flags.melee_safe_reach or 12) then
                    meowState.LastMeleeAttack = now
                    pcall(function()
                        if flags.melee_auto_face_back ~= false then
                            myRoot.CFrame = CFrame.new(myRoot.Position, myRoot.Position - root.CFrame.LookVector)
                        end
                        local tool = myChar:FindFirstChildOfClass("Tool")
                        if tool then tool:Activate() end
                    end)
                    break
                end
            end
        end
    end
end

local function runAntiAim()
    if not flags.antiaim_enabled then return end
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local pitchVal = antiaim_pitch(flags.antiaim_pitch, flags.antiaim_custom_pitch)
    local yawVal = antiaim_yaw(flags.antiaim_yaw, flags.antiaim_spin_speed, flags.antiaim_jitter_range)

    pcall(function()
        local baseLook = Camera.CFrame.LookVector
        local baseAngle = math.atan2(-baseLook.X, -baseLook.Z)
        local rot = CFrame.Angles(0, baseAngle + math.rad(yawVal), 0) * CFrame.Angles(math.rad(pitchVal), 0, 0)
        root.CFrame = CFrame.new(root.Position) * rot
    end)
end

local function updateCameraAndWorld(dt)

    if flags.third_person then
        pcall(function()
            local char = LocalPlayer.Character
            if char and LocalPlayer.CameraMode ~= Enum.CameraMode.Classic then
                LocalPlayer.CameraMode = Enum.CameraMode.Classic
            end
        end)
    end

    if flags.camera_fov_enabled and Camera then
        if not meowState.OriginalCameraFov then
            meowState.OriginalCameraFov = Camera.FieldOfView
        end
        Camera.FieldOfView = flags.camera_fov or 90
    elseif meowState.OriginalCameraFov and Camera then
        Camera.FieldOfView = meowState.OriginalCameraFov
        meowState.OriginalCameraFov = nil
    end

    if flags.world_sky_autorotate then
        local spd = (flags.world_sky_rotate_speed or 100) / 100
        Lighting.ClockTime = (Lighting.ClockTime + (dt * spd)) % 24
    end

    if flags.anti_flash then
        pcall(function()
            local fb = Lighting:FindFirstChild("Flashbang") or Camera:FindFirstChild("Flashbang")
            if fb then fb:Destroy() end
        end)
    end
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if not checkcaller() and flags.silent_aim_enabled then
        if (method == "Raycast" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRay") and self == Workspace then
            local origin = args[1]

            if fakePos.Enabled and fakePos.VirtualCF then
                origin = fakePos.VirtualCF.Position
                args[1] = origin
            end
            local target = meowState.CurrentTarget or get_target()
            if target and target.HitPart then
                local hitChance = flags.hit_chance or 100
                if math.random(1, 100) <= hitChance then
                    local targetDir = (target.HitPart.Position - origin).Unit * 1000
                    args[2] = targetDir
                    if fakePos.Enabled and fakePos.AutoHandoff then
                        fakePos.HandoffTicks = 2
                    end
                    return oldNamecall(self, table.unpack(args))
                end
            end
        end
    end

    return oldNamecall(self, ...)
end)

window:seperator({ name = "game" })

local mainRageTab, mainVoidspamTab, mainLegitTab, mainAATab = window:tab({
    name = "main",
    icon = "rbxassetid://10723415766",
    tabs = { "rage", "voidspam", "legit", "anti-aim" }
})

do
    local col1 = mainRageTab:column({})
    local secSilent = col1:section({ name = "Silent Aim Suite", size = 0.63, default = true, icon = "rbxassetid://6031075931" })

    secSilent:toggle({
        name      = "Enable Silent Aim",
        default   = false,
        seperator = true,
        callback  = function(v) flags.silent_aim_enabled = v end
    })

    secSilent:slider({
        name      = "FOV Radius",
        min       = 10,
        max       = 800,
        interval  = 5,
        default   = 120,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.fov_radius_smoothed = v end
    })

    local fovVis = secSilent:toggle({
        name      = "Visualise FOV",
        default   = false,
        seperator = true,
        callback  = function(v) flags.silent_aim_visualise_range = v end
    })
    fovVis:colorpicker({
        name     = "FOV Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.fov_color = c end
    })

    local fovSettings = fovVis:settings({})
    fovSettings:toggle({
        name      = "Spin FOV (Rainbow)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.fov_spin_value = v end
    })
    fovSettings:slider({
        name      = "Spin Speed",
        min       = 1,
        max       = 30,
        interval  = 1,
        default   = 10,
        seperator = true,
        callback  = function(v) flags.fov_rotation_speed = v end
    })
    fovSettings:toggle({
        name      = "Filled FOV Circle",
        default   = false,
        seperator = true,
        callback  = function(v) flags.fov_filled = v end
    })

    secSilent:slider({
        name      = "Hit Chance",
        min       = 1,
        max       = 100,
        interval  = 1,
        default   = 100,
        suffix    = " %",
        seperator = true,
        callback  = function(v) flags.hit_chance = v end
    })

    secSilent:toggle({
        name      = "Riot Shield Check",
        default   = false,
        seperator = true,
        callback  = function(v) flags.riot_shield_check = v end
    })

    secSilent:toggle({
        name      = "Avoid Katana Deflect",
        default   = false,
        seperator = true,
        callback  = function(v) flags.avoid_katana_deflect = v end
    })

    local secExploits = col1:section({ name = "Wallbang & CFrame Manipulation", size = 0.37, default = true, icon = "rbxassetid://6031075931" })

    secExploits:toggle({
        name      = "Wallbang / Manipulation",
        default   = false,
        seperator = true,
        callback  = function(v) flags.manipulation_enabled = v end
    })

    secExploits:toggle({
        name      = "Wallbang V2 Solver",
        default   = false,
        seperator = true,
        callback  = function(v) flags.wallbang_solver_v2 = v end
    })

    secExploits:toggle({
        name      = "Teleport V2 Origin",
        default   = false,
        seperator = true,
        callback  = function(v) flags.teleport_v2_origin = v end
    })

    local col2 = mainRageTab:column({})
    local secRageTarget = col2:section({ name = "Targeting & Priority", size = 0.63, default = true, icon = "rbxassetid://6031075931" })

    secRageTarget:textbox({
        name      = "Priority Username",
        default   = "",
        seperator = true,
        callback  = function(v) flags.priority_user_input = v end
    })

    secRageTarget:button({
        name     = "Add to Ragebot Priority",
        callback = function()
            local u = flags.priority_user_input
            if u and #u > 0 then
                meowState.PriorityList[u] = true
                if Library and Library.notifications then
                    Library.notifications:create_notification({
                        name     = "Priority Added",
                        info     = "Added " .. u .. " to Ragebot Priority list",
                        lifetime = 3
                    })
                end
            end
        end
    })

    secRageTarget:toggle({
        name      = "Ragebot Priority",
        default   = false,
        seperator = true,
        callback  = function(v) flags.ragebot_priority = v end
    })

    secRageTarget:dropdown({
        name      = "Target Hitbox",
        items     = { "Head", "Torso", "Random", "Smart Lowest HP" },
        default   = "Head",
        seperator = true,
        callback  = function(v) flags.target_hitbox_choice = v end
    })

    secRageTarget:dropdown({
        name      = "Priority Method",
        items     = { "Distance", "Lowest Health", "FOV", "Crosshair" },
        default   = "Distance",
        seperator = true,
        callback  = function(v) flags.targeting_priority_method = v end
    })

    secRageTarget:toggle({
        name      = "Auto Weapon Swap When Empty",
        default   = false,
        seperator = true,
        callback  = function(v) flags.auto_weapon_swap = v end
    })

    local secMelee = col2:section({ name = "Knife Rage & Melee Aura", size = 0.37, default = true, icon = "rbxassetid://6031075931" })

    secMelee:toggle({
        name      = "Knife / Melee Rage",
        default   = false,
        seperator = true,
        callback  = function(v) flags.melee_aura = v end
    })

    secMelee:slider({
        name      = "Melee Safe Reach",
        min       = 5,
        max       = 25,
        interval  = 1,
        default   = 16,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.melee_reach = v end
    })

    secMelee:toggle({
        name      = "Auto Face Back (Silent Backstab)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.auto_face_back = v end
    })
end

do
    local col1 = mainVoidspamTab:column({})
    local secDesync = col1:section({ name = "Subterranean & Void Desync", default = true, icon = "rbxassetid://6031075931" })

    secDesync:dropdown({
        name      = "Dropdown",
        items     = { "Position Desync V2", "Position Desync V1", "Underground V2", "Void Teleport" },
        default   = "Position Desync V2",
        seperator = true,
        callback  = function(v) fakePos.DesyncMode = v end
    })

    secDesync:toggle({
        name      = "Auto Void On Low HP (< 25 HP)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.auto_void_low_hp = v end
    })

    secDesync:toggle({
        name      = "Melee Underground Strike",
        default   = false,
        seperator = true,
        callback  = function(v) flags.melee_underground_strike = v end
    })

    secDesync:slider({
        name      = "Melee Desync Reach",
        min       = 1,
        max       = 30,
        interval  = 1,
        default   = 18,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.melee_reach = v end
    })

    local col2 = mainVoidspamTab:column({})
    local secLag = col2:section({ name = "Packet Choking (Fake Lag)", default = true, icon = "rbxassetid://6031075931" })

    secLag:toggle({
        name      = "Fake Lag / Choke Packets",
        default   = false,
        seperator = true,
        callback  = function(v) flags.fakelag_enabled = v end
    })

    secLag:slider({
        name      = "Choke Limit",
        min       = 1,
        max       = 20,
        interval  = 1,
        default   = 6,
        suffix    = " ticks",
        seperator = true,
        callback  = function(v) flags.fakelag_choke = v end
    })

    secLag:dropdown({
        name      = "Dropdown",
        items     = { "Fluctuate", "Static", "Adaptive", "Random", "Pulse" },
        default   = "Fluctuate",
        seperator = true,
        callback  = function(v) flags.fakelag_mode = v end
    })

    secLag:toggle({
        name      = "Break Lag Comp (LC Breaker)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.break_lag_comp = v end
    })
end

do
    local col1 = mainLegitTab:column({})
    local secAimbot = col1:section({ name = "Legit Aimbot", default = true, icon = "rbxassetid://6031075931" })

    secAimbot:toggle({
        name      = "Enable Aimbot",
        default   = false,
        seperator = true,
        callback  = function(v) flags.aimbot_enabled = v end
    })

    secAimbot:keybind({
        name     = "Aim Keybind",
        mode     = "Hold",
        default  = Enum.KeyCode.E,
        callback = function(active) flags.aimbot_active = active end
    })

    secAimbot:slider({
        name      = "Smoothness",
        min       = 1,
        max       = 25,
        interval  = 1,
        default   = 6,
        seperator = true,
        callback  = function(v) flags.aimbot_smooth_step = v end
    })

    secAimbot:slider({
        name      = "Aimbot FOV",
        min       = 10,
        max       = 500,
        interval  = 5,
        default   = 90,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.aimbot_radius_smoothed = v end
    })

    secAimbot:toggle({
        name      = "Visualise Aimbot FOV",
        default   = false,
        seperator = true,
        callback  = function(v) flags.aimbot_visualise_range = v end
    })

    secAimbot:toggle({
        name      = "Wall Check",
        default   = false,
        seperator = true,
        callback  = function(v) flags.aimbot_wall_check = v end
    })

    local col2 = mainLegitTab:column({})
    local secTrigger = col2:section({ name = "Triggerbot & Recoil", default = true, icon = "rbxassetid://6031075931" })

    secTrigger:toggle({
        name      = "Enable Triggerbot",
        default   = false,
        seperator = true,
        callback  = function(v) flags.triggerbot_enabled = v end
    })

    secTrigger:slider({
        name      = "Reaction Delay",
        min       = 0,
        max       = 200,
        interval  = 10,
        default   = 20,
        suffix    = " ms",
        seperator = true,
        callback  = function(v) flags.triggerbot_delay = v end
    })

    secTrigger:toggle({
        name      = "No Recoil",
        default   = false,
        seperator = true,
        callback  = function(v) flags.no_recoil = v end
    })

    secTrigger:toggle({
        name      = "No Spread",
        default   = false,
        seperator = true,
        callback  = function(v) flags.no_spread = v end
    })
end

do
    local col1 = mainAATab:column({})
    local secAA = col1:section({ name = "HvH Anti-Aim Angles", default = true, icon = "rbxassetid://6031075931" })

    secAA:toggle({
        name      = "Enable Anti-Aim",
        default   = false,
        seperator = true,
        callback  = function(v) flags.antiaim_enabled = v end
    })

    secAA:dropdown({
        name      = "Anti-Aim Preset",
        items     = { "Custom", "Spinbot", "Jitter Fast", "Jitter Slow", "Sway HvH", "Backward", "Side Angles (Left)", "Side Angles (Right)", "Random HvH", "Block Anti-Aim" },
        default   = "Custom",
        seperator = true,
        callback  = function(v) flags.antiaim_preset = v end
    })

    secAA:dropdown({
        name      = "Yaw Mode",
        items     = { "None", "Backwards", "Left", "Right", "Spin", "Sway", "Jitter", "Random", "Offset", "Custom", "Block", "LBY Breaker", "Freestanding" },
        default   = "Spin",
        seperator = true,
        callback  = function(v) flags.yaw_type = v end
    })

    secAA:dropdown({
        name      = "Pitch Mode",
        items     = { "None", "Up", "Down", "Up & Down", "Random", "Offset", "Custom", "Extended Random", "Extended Custom", "Zero" },
        default   = "Down",
        seperator = true,
        callback  = function(v) flags.pitch_type = v end
    })

    secAA:slider({
        name      = "Rotation Speed",
        min       = 1,
        max       = 50,
        interval  = 1,
        default   = 20,
        seperator = true,
        callback  = function(v) flags.rotation_speed = v end
    })

    secAA:slider({
        name      = "Jitter Angle Range",
        min       = 5,
        max       = 180,
        interval  = 5,
        default   = 60,
        suffix    = " deg",
        seperator = true,
        callback  = function(v) flags.jitter_range = v end
    })

    local col2 = mainAATab:column({})
    local secAAExp = col2:section({ name = "Anti-Aim Defensive Exploits", default = true, icon = "rbxassetid://6031075931" })

    secAAExp:toggle({
        name      = "Hide Head Angle",
        default   = false,
        seperator = true,
        callback  = function(v) flags.hide_head = v end
    })

    secAAExp:toggle({
        name      = "Camera Replication Decouple",
        default   = false,
        seperator = true,
        callback  = function(v) flags.camera_bypass = v end
    })

    secAAExp:toggle({
        name      = "Preserve Movement Direction",
        default   = false,
        seperator = true,
        callback  = function(v) flags.preserve_movement = v end
    })

    secAAExp:toggle({
        name      = "Pause On Attack / Knife",
        default   = false,
        seperator = true,
        callback  = function(v) flags.pause_on_attack = v end
    })
end

local visVMTab, visFXTab, visHUDTab, visWorldTab = window:tab({
    name = "visuals",
    icon = "rbxassetid://6031075931",
    tabs = { "viewmodel", "effects", "hud", "world" }
})

do
    local col1 = visVMTab:column({})
    local secVM = col1:section({
        name    = '<u>viewmodel</u>  <font color="rgb(72, 72, 73)">camera</font>',
        default = true,
        icon    = "rbxassetid://6031075931"
    })

    secVM:toggle({
        name      = "show cosmetics changer",
        default   = true,
        seperator = true,
        callback  = function(v)
            flags.show_cosmetics_changer = v
            pcall(function()
                if shared.MeowCosmeticChanger and shared.MeowCosmeticChanger.SetVisible then
                    shared.MeowCosmeticChanger.SetVisible(v)
                elseif shared.CosmeticChangerWindow then
                    shared.CosmeticChangerWindow.Visible = v
                end
            end)
            pcall(function()
                local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
                local pill = coreGui:FindFirstChild("_MeowCosmeticPill")
                if pill then pill.Enabled = v end
            end)
        end
    })

    secVM:dropdown({
        name      = "disable",
        items     = { "None", "Arms", "Gun", "Both" },
        default   = "None",
        seperator = true,
        callback  = function(v) flags.vm_disable_parts = v end
    })

    secVM:toggle({
        name      = "override fps",
        default   = false,
        seperator = true,
        callback  = function(v) flags.viewmodel_fps_override = v end
    })

    secVM:slider({
        name      = "recoil percent",
        min       = 0,
        max       = 100,
        interval  = 1,
        default   = 100,
        style     = "bar",
        suffix    = "%",
        seperator = true,
        callback  = function(v) flags.recoil_percent = v end
    })

    local chamsTog = secVM:toggle({
        name      = "chams",
        default   = false,
        seperator = true,
        callback  = function(v) flags.item_chams = v end
    })
    chamsTog:colorpicker({
        name     = "Chams 1",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.item_chams_color = c end
    })
    chamsTog:colorpicker({
        name     = "Chams 2",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.item_chams_color2 = c end
    })

    secVM:toggle({
        name      = "offset",
        default   = false,
        seperator = true,
        callback  = function(v) flags.vm_offset_enabled = v end
    })

    local col2 = visVMTab:column({})
    local secOverride = col2:section({
        name    = '<u>override</u>  <font color="rgb(72, 72, 73)">item   scaling</font>',
        size    = 0.63,
        default = true,
        icon    = "rbxassetid://6031075931"
    })

    secOverride:toggle({
        name      = "viewmodel appearance",
        default   = false,
        seperator = true,
        callback  = function(v) flags.vm_appearance = v end
    })

    local wireToggle = secOverride:toggle({
        name      = "gun wireframe",
        default   = false,
        seperator = true,
        callback  = function(v) flags.item_wireframe = v end
    })
    wireToggle:colorpicker({
        name     = "Wire Color 1",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.wireframe_color = c end
    })
    wireToggle:colorpicker({
        name     = "Wire Color 2",
        color    = Color3.fromRGB(155, 100, 255),
        callback = function(c) flags.wireframe_color2 = c end
    })

    secOverride:toggle({
        name      = "arm appearance",
        default   = false,
        seperator = true,
        callback  = function(v) flags.arm_appearance = v end
    })

    secOverride:toggle({
        name      = "character appearance",
        default   = false,
        seperator = true,
        callback  = function(v) flags.char_appearance = v end
    })

    local colTog = secOverride:toggle({
        name      = "color",
        default   = false,
        seperator = true,
        callback  = function(v) flags.color_override = v end
    })
    colTog:colorpicker({
        name     = "Override Tint",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.global_color_override = c end
    })

    secOverride:toggle({
        name      = "material",
        default   = false,
        seperator = true,
        callback  = function(v) flags.item_material_enabled = v end
    })

    secOverride:dropdown({
        name      = "material",
        items     = { "ForceField", "Neon", "Plastic", "Glass", "Foil" },
        default   = "ForceField",
        seperator = true,
        callback  = function(v) flags.item_chams_material = v end
    })

    secOverride:toggle({
        name      = "disable textures",
        default   = false,
        seperator = true,
        callback  = function(v) flags.disable_textures = v end
    })

    secOverride:slider({
        name      = "transparency",
        min       = 0,
        max       = 100,
        interval  = 1,
        default   = 100,
        style     = "bar",
        suffix    = "%",
        seperator = true,
        callback  = function(v) flags.item_chams_transparency = v / 100 end
    })

    -- Section 3: Cosmetic Changer
    local secCosmetic = col2:section({
        name    = "cosmetic - changer",
        size    = 0.37,
        default = true,
        icon    = "rbxassetid://6031075931"
    })

    secCosmetic:toggle({
        name      = "unlock all",
        default   = false,
        seperator = true,
        callback  = function(v)
            flags.unlock_all = v
            pcall(function()
                if shared.SyncUnlockAll then
                    shared.SyncUnlockAll(v)
                end
            end)
        end
    })

    secCosmetic:toggle({
        name      = "unock all emotes are fe",
        default   = false,
        seperator = true,
        callback  = function(v)
            flags.unlock_emotes_fe = v
            pcall(function()
                if shared.SyncUnlockAll then
                    shared.SyncUnlockAll(flags.unlock_all)
                end
            end)
        end
    })

    pcall(function()
        secCosmetic:label({
            name      = '<font color="rgb(120, 120, 130)">everyone can see them</font>',
            seperator = true
        })
    end)
end

do
    local col1 = visFXTab:column({})
    local secHit = col1:section({ name = "Hit Effects & Sounds", default = true, icon = "rbxassetid://6031075931" })

    secHit:toggle({
        name      = "Hit Sound Enabled",
        default   = false,
        seperator = true,
        callback  = function(v) flags.hit_sound_enabled = v end
    })

    secHit:dropdown({
        name      = "Hit Sound Preset",
        items     = { "Rust", "Skeet", "Bell", "Bonk", "Neverlose", "Bubble" },
        default   = "Rust",
        seperator = true,
        callback  = function(v) flags.hit_sound_preset = v end
    })

    secHit:toggle({
        name      = "Kill Sound Enabled",
        default   = false,
        seperator = true,
        callback  = function(v) flags.kill_sound_enabled = v end
    })

    secHit:dropdown({
        name      = "Kill Sound Preset",
        items     = { "Fatality", "Headshot", "Skeet", "Oof" },
        default   = "Fatality",
        seperator = true,
        callback  = function(v) flags.kill_sound_preset = v end
    })

    secHit:slider({
        name      = "Sound Volume",
        min       = 0.1,
        max       = 2.0,
        interval  = 0.1,
        default   = 1.0,
        seperator = true,
        callback  = function(v) flags.sound_volume = v end
    })

    local wmToggle = secHit:toggle({
        name      = "3D World Hitmarker",
        default   = false,
        seperator = true,
        callback  = function(v) flags.world_marker_enabled = v end
    })
    wmToggle:colorpicker({
        name     = "Marker Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.world_marker_color = c end
    })
end

do
    local col1 = visHUDTab:column({})
    local secTH = col1:section({ name = "Target HUD Card", default = true, icon = "rbxassetid://6031075931" })

    secTH:toggle({
        name      = "Enable Target Info HUD",
        default   = false,
        seperator = true,
        callback  = function(v) flags.target_hud = v end
    })

    secTH:toggle({
        name      = "Preview While Menu Open",
        default   = false,
        seperator = true,
        callback  = function(v) flags.target_hud_preview = v end
    })

    secTH:slider({
        name      = "HUD Scale Multiplier",
        min       = 0.5,
        max       = 2.0,
        interval  = 0.05,
        default   = 1.0,
        seperator = true,
        callback  = function(v) flags.target_hud_scale = v end
    })

    secTH:toggle({
        name      = "Show Music Player",
        default   = false,
        seperator = true,
        callback  = function(v)
            if shared.MeowMusicPlayer and shared.MeowMusicPlayer.MainFrame then
                shared.MeowMusicPlayer.MainFrame.Visible = v
            end
        end
    })

    local col2 = visHUDTab:column({})
    local secCross = col2:section({ name = "Procedural Crosshair", default = true, icon = "rbxassetid://6031075931" })

    local crossToggle = secCross:toggle({
        name      = "Custom Crosshair",
        default   = false,
        seperator = true,
        callback  = function(v) flags.crosshair_enabled = v end
    })
    crossToggle:colorpicker({
        name     = "Crosshair Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.crosshair_color = c end
    })

    secCross:toggle({
        name      = "Rainbow Crosshair",
        default   = false,
        seperator = true,
        callback  = function(v) flags.crosshair_rainbow = v end
    })

    secCross:slider({
        name      = "Rainbow Speed",
        min       = 1,
        max       = 10,
        interval  = 1,
        default   = 2,
        seperator = true,
        callback  = function(v) flags.crosshair_rainbow_speed = v end
    })

    secCross:toggle({
        name      = "Crosshair Outlines",
        default   = false,
        seperator = true,
        callback  = function(v) flags.crosshair_outline = v end
    })

    local dotToggle = secCross:toggle({
        name      = "Center Dot",
        default   = false,
        seperator = true,
        callback  = function(v) flags.crosshair_dot = v end
    })
    dotToggle:colorpicker({
        name     = "Dot Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.crosshair_dot_color = c end
    })

    secCross:slider({
        name      = "Center Dot Size",
        min       = 1,
        max       = 8,
        interval  = 0.5,
        default   = 2.5,
        seperator = true,
        callback  = function(v) flags.crosshair_dot_size = v end
    })

    secCross:toggle({
        name      = "T-Shape (No Top Line)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.crosshair_t_shape = v end
    })

    secCross:slider({
        name      = "Crosshair Length",
        min       = 1,
        max       = 50,
        interval  = 1,
        default   = 14,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.crosshair_length = v end
    })

    secCross:slider({
        name      = "Crosshair Gap / Offset",
        min       = 0,
        max       = 30,
        interval  = 1,
        default   = 6,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.crosshair_offset = v end
    })

    secCross:slider({
        name      = "Crosshair Thickness",
        min       = 1,
        max       = 8,
        interval  = 1,
        default   = 2,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.crosshair_thickness = v end
    })

    secCross:slider({
        name      = "Dynamic Rotation (Spin)",
        min       = 0,
        max       = 10,
        interval  = 0.2,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.crosshair_rotation_speed = v end
    })

    secCross:slider({
        name      = "Static Rotation Angle",
        min       = 0,
        max       = 360,
        interval  = 5,
        default   = 0,
        suffix    = " deg",
        seperator = true,
        callback  = function(v) flags.crosshair_rotation = v end
    })

    secCross:slider({
        name      = "Bouncing Speed",
        min       = 0,
        max       = 15,
        interval  = 0.5,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.crosshair_bounce_speed = v end
    })

    secCross:slider({
        name      = "Bouncing Amplitude",
        min       = 0,
        max       = 20,
        interval  = 1,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.crosshair_bounce_amp = v end
    })

    secCross:toggle({
        name      = "Hitmarker Dynamic Pulse",
        default   = false,
        seperator = true,
        callback  = function(v) flags.crosshair_hit_pulse = v end
    })
end

do
    local col1 = visWorldTab:column({})
    local secLighting = col1:section({ name = "World Lighting Modulation", default = true, icon = "rbxassetid://6031075931" })

    local ambToggle = secLighting:toggle({
        name      = "Ambient Override",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_ambient_enabled = v end
    })
    ambToggle:colorpicker({
        name     = "Ambient Color",
        color    = Color3.fromRGB(150, 150, 150),
        callback = function(c) flags.lighting_ambient_color = c end
    })

    local outAmbToggle = secLighting:toggle({
        name      = "Outdoor Ambient Override",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_outdoor_ambient_enabled = v end
    })
    outAmbToggle:colorpicker({
        name     = "Outdoor Color",
        color    = Color3.fromRGB(120, 120, 140),
        callback = function(c) flags.lighting_outdoor_ambient_color = c end
    })

    secLighting:toggle({
        name      = "Override Brightness",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_brightness_enabled = v end
    })

    secLighting:slider({
        name      = "Brightness Value",
        min       = 0,
        max       = 10,
        interval  = 0.1,
        default   = 2,
        seperator = true,
        callback  = function(v) flags.lighting_brightness_value = v end
    })

    secLighting:toggle({
        name      = "Override Time (ClockTime)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_clocktime_enabled = v end
    })

    secLighting:slider({
        name      = "Time of Day",
        min       = 0,
        max       = 24,
        interval  = 0.5,
        default   = 14,
        suffix    = " h",
        seperator = true,
        callback  = function(v) flags.lighting_clocktime_value = v end
    })

    local fogToggle = secLighting:toggle({
        name      = "Custom Fog Modulation",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_fog_enabled = v end
    })
    fogToggle:colorpicker({
        name     = "Fog Color",
        color    = Color3.fromRGB(160, 160, 180),
        callback = function(c) flags.lighting_fog_color = c end
    })

    secLighting:slider({
        name      = "Fog Start Distance",
        min       = 0,
        max       = 500,
        interval  = 10,
        default   = 0,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.lighting_fog_start = v end
    })

    secLighting:slider({
        name      = "Fog End Distance",
        min       = 50,
        max       = 3000,
        interval  = 50,
        default   = 1000,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.lighting_fog_end = v end
    })

    secLighting:toggle({
        name      = "Global Shadows",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_shadows_enabled = v end
    })

    secLighting:slider({
        name      = "Shadow Softness",
        min       = 0,
        max       = 1,
        interval  = 0.05,
        default   = 0.5,
        seperator = true,
        callback  = function(v) flags.lighting_shadow_softness = v end
    })

    secLighting:toggle({
        name      = "Exposure Compensation",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_exposure_enabled = v end
    })

    secLighting:slider({
        name      = "Exposure Value",
        min       = -3,
        max       = 3,
        interval  = 0.1,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.lighting_exposure_value = v end
    })

    secLighting:toggle({
        name      = "Lighting Technology",
        default   = false,
        seperator = true,
        callback  = function(v) flags.lighting_technology_enabled = v end
    })

    secLighting:dropdown({
        name      = "Technology Mode",
        items     = { "Future", "ShadowMap", "Compatibility", "Voxel" },
        default   = "Future",
        seperator = true,
        callback  = function(v) flags.lighting_technology = v end
    })

    local col2 = visWorldTab:column({})
    local secSky = col2:section({ name = "Skybox & Atmosphere", default = true, icon = "rbxassetid://6031075931" })

    secSky:toggle({
        name      = "Enable Skybox Override",
        default   = false,
        seperator = true,
        callback  = function(v)
            flags.world_skybox_enabled = v
            applySkybox(flags.skybox_preset or "Synthwave")
        end
    })

    secSky:dropdown({
        name      = "Skybox Preset",
        items     = {
            "Synthwave", "Purple Nebula", "Vaporwave", "Night Sky", "Red Galaxy", "Sunset",
            "GreenHaze", "Space2", "PinkMountains", "Valentines", "PinkArt", "PurplePlanet",
            "Blizzard", "Winter", "FlamingSunset", "Mountains", "FPSBoost", "AestheticMountains",
            "BetterNight3", "Galaxy2", "Aesthetic3", "PurpleSpace", "Pink", "PurpleNight",
            "Flame", "Galaxy3", "Storm", "Deep Space"
        },
        default   = "Synthwave",
        seperator = true,
        callback  = function(v)
            flags.skybox_preset = v
            if flags.world_skybox_enabled then applySkybox(v) end
        end
    })

    secSky:toggle({
        name      = "Auto Rotate Sky (Day Cycle)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.world_sky_autorotate = v end
    })

    secSky:slider({
        name      = "Sky Rotation Speed",
        min       = 10,
        max       = 500,
        interval  = 10,
        default   = 100,
        seperator = true,
        callback  = function(v) flags.world_sky_rotate_speed = v end
    })

    local atmToggle = secSky:toggle({
        name      = "Atmosphere Changer",
        default   = false,
        seperator = true,
        callback  = function(v) flags.atmosphere_enabled = v end
    })
    atmToggle:colorpicker({
        name     = "Atmosphere Color",
        color    = Color3.fromRGB(199, 170, 107),
        callback = function(c) flags.atmosphere_color = c end
    })
    atmToggle:colorpicker({
        name     = "Atmosphere Decay",
        color    = Color3.fromRGB(106, 112, 125),
        callback = function(c) flags.atmosphere_decay = c end
    })

    secSky:slider({
        name      = "Atmosphere Density",
        min       = 0,
        max       = 1,
        interval  = 0.05,
        default   = 0.3,
        seperator = true,
        callback  = function(v) flags.atmosphere_density = v end
    })

    secSky:slider({
        name      = "Atmosphere Haze",
        min       = 0,
        max       = 10,
        interval  = 0.5,
        default   = 1,
        seperator = true,
        callback  = function(v) flags.atmosphere_haze = v end
    })

    secSky:slider({
        name      = "Atmosphere Glare",
        min       = 0,
        max       = 1,
        interval  = 0.05,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.atmosphere_glare = v end
    })

    local ccToggle = secSky:toggle({
        name      = "Color Correction Effect",
        default   = false,
        seperator = true,
        callback  = function(v) flags.color_correction_enabled = v end
    })
    ccToggle:colorpicker({
        name     = "Tint Color",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.cc_tint_color = c end
    })

    secSky:slider({
        name      = "Color Saturation",
        min       = -1,
        max       = 2,
        interval  = 0.1,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.cc_saturation = v end
    })

    secSky:slider({
        name      = "Color Contrast",
        min       = -1,
        max       = 2,
        interval  = 0.1,
        default   = 0,
        seperator = true,
        callback  = function(v) flags.cc_contrast = v end
    })

    local secRemovals = col2:section({ name = "World Removals & Camera", default = true, icon = "rbxassetid://6031075931" })

    secRemovals:toggle({
        name      = "No Textures (Map Stripper)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.world_no_textures = v end
    })

    secRemovals:toggle({
        name      = "No Fog",
        default   = false,
        seperator = true,
        callback  = function(v) flags.world_no_fog = v end
    })

    secRemovals:toggle({
        name      = "Anti-Flashbang",
        default   = false,
        seperator = true,
        callback  = function(v) flags.anti_flash = v end
    })

    secRemovals:toggle({
        name      = "Anti-Screen Shake",
        default   = false,
        seperator = true,
        callback  = function(v) flags.anti_shake = v end
    })

    secRemovals:toggle({
        name      = "Custom Camera FOV",
        default   = false,
        seperator = true,
        callback  = function(v) flags.camera_fov_enabled = v end
    })

    secRemovals:slider({
        name      = "Camera Field of View",
        min       = 60,
        max       = 130,
        interval  = 1,
        default   = 90,
        suffix    = " deg",
        seperator = true,
        callback  = function(v) flags.camera_fov = v end
    })

    secRemovals:toggle({
        name      = "Third Person POV",
        default   = false,
        seperator = true,
        callback  = function(v) flags.third_person = v end
    })
end

local espPlayersTab, espChamsTab, espTracersTab = window:tab({
    name = "esp",
    icon = "rbxassetid://10734975692",
    tabs = { "Players", "Chams", "Tracers" }
})

do
    local col1 = espPlayersTab:column({})
    local secEnemy = col1:section({ name = "Enemy ESP", default = true, icon = "rbxassetid://6031075931" })

    secEnemy:toggle({
        name      = "Enable Enemy ESP",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_enabled = v end
    })

    secEnemy:dropdown({
        name      = "Box Style",
        items     = { "Corner", "Full", "3D Box" },
        default   = "Corner",
        seperator = true,
        callback  = function(v) flags.esp_box_style = v end
    })

    local boxTog = secEnemy:toggle({
        name      = "Bounding Box",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_boxes = v end
    })
    boxTog:colorpicker({
        name     = "Box Color",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.esp_box_color = c end
    })

    local fillTog = secEnemy:toggle({
        name      = "Filled Box",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_box_fill = v end
    })
    fillTog:colorpicker({
        name     = "Fill Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.esp_fill_color = c end
    })

    secEnemy:dropdown({
        name      = "Box Fit",
        items     = { "Dynamic", "Static" },
        default   = "Dynamic",
        seperator = true,
        callback  = function(v) flags.esp_box_fit = v end
    })

    local nameTog = secEnemy:toggle({
        name      = "Name Tags",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_names = v end
    })
    nameTog:colorpicker({
        name     = "Name Color",
        color    = Color3.fromRGB(240, 240, 240),
        callback = function(c) flags.esp_name_color = c end
    })

    local hpTog = secEnemy:toggle({
        name      = "Health Bar",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_health_bars = v end
    })
    hpTog:colorpicker({
        name     = "Health Bar Color",
        color    = Color3.fromRGB(0, 255, 120),
        callback = function(c) flags.esp_health_color = c end
    })

    secEnemy:dropdown({
        name      = "Health Color Mode",
        items     = { "Reactive", "Gradient", "Solid" },
        default   = "Reactive",
        seperator = true,
        callback  = function(v) flags.esp_health_mode = v end
    })

    local hpNum = secEnemy:toggle({
        name      = "Health Number",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_health_number = v end
    })
    hpNum:colorpicker({
        name     = "HP Num Color",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.esp_hp_num_color = c end
    })

    local ammoTog = secEnemy:toggle({
        name      = "Ammo Bar",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_ammo_bar = v end
    })
    ammoTog:colorpicker({
        name     = "Ammo Bar Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.esp_ammo_color = c end
    })

    secEnemy:dropdown({
        name      = "Ammo Color Mode",
        items     = { "Solid", "Gradient", "Reactive" },
        default   = "Solid",
        seperator = true,
        callback  = function(v) flags.esp_ammo_mode = v end
    })

    local wepTog = secEnemy:toggle({
        name      = "Held Weapon",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_weapons = v end
    })
    wepTog:colorpicker({
        name     = "Weapon Color",
        color    = Color3.fromRGB(220, 220, 220),
        callback = function(c) flags.esp_weapon_color = c end
    })

    local distTog = secEnemy:toggle({
        name      = "Distance",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_distance = v end
    })
    distTog:colorpicker({
        name     = "Distance Color",
        color    = Color3.fromRGB(180, 180, 180),
        callback = function(c) flags.esp_dist_color = c end
    })

    local rankTog = secEnemy:toggle({
        name      = "Rank Badge",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_rank = v end
    })
    rankTog:colorpicker({
        name     = "Rank Color",
        color    = Color3.fromRGB(255, 215, 0),
        callback = function(c) flags.esp_rank_color = c end
    })

    local streakTog = secEnemy:toggle({
        name      = "Win Streak",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_streak = v end
    })
    streakTog:colorpicker({
        name     = "Streak Color",
        color    = Color3.fromRGB(255, 100, 50),
        callback = function(c) flags.esp_streak_color = c end
    })

    local deflTog = secEnemy:toggle({
        name      = "Deflecting (Katana Shield)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_deflecting = v end
    })
    deflTog:colorpicker({
        name     = "Deflecting Color",
        color    = Color3.fromRGB(255, 0, 150),
        callback = function(c) flags.esp_deflect_color = c end
    })

    local col2 = espPlayersTab:column({})
    local secSettings = col2:section({ name = "Teammates & Text Settings", default = true, icon = "rbxassetid://6031075931" })

    secSettings:toggle({
        name      = "Enable Teammates ESP",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_team_enabled = v end
    })

    local tmBox = secSettings:toggle({
        name      = "Teammate Box",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_team_boxes = v end
    })
    tmBox:colorpicker({
        name     = "Team Box Color",
        color    = Color3.fromRGB(80, 180, 255),
        callback = function(c) flags.esp_team_box_color = c end
    })

    local tmName = secSettings:toggle({
        name      = "Teammate Name",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_team_names = v end
    })
    tmName:colorpicker({
        name     = "Team Name Color",
        color    = Color3.fromRGB(80, 180, 255),
        callback = function(c) flags.esp_team_name_color = c end
    })

    local tmHp = secSettings:toggle({
        name      = "Teammate Health Bar",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_team_health = v end
    })
    tmHp:colorpicker({
        name     = "Team HP Color",
        color    = Color3.fromRGB(0, 255, 120),
        callback = function(c) flags.esp_team_hp_color = c end
    })

    secSettings:toggle({
        name      = "Use Display Names",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_display_names = v end
    })

    secSettings:dropdown({
        name      = "ESP Font",
        items     = { "Gotham", "SourceSans", "Arial", "Code", "Roboto" },
        default   = "Code",
        seperator = true,
        callback  = function(v) flags.esp_font_choice = v end
    })

    secSettings:slider({
        name      = "ESP Font Size",
        min       = 8,
        max       = 32,
        interval  = 1,
        default   = 13,
        seperator = true,
        callback  = function(v) flags.esp_font_size = v end
    })

    secSettings:dropdown({
        name      = "Text Case",
        items     = { "Standard", "UPPERCASE", "lowercase" },
        default   = "lowercase",
        seperator = true,
        callback  = function(v) flags.esp_text_case = v end
    })

    secSettings:dropdown({
        name      = "Text Surround",
        items     = { "None", "[]", "()", "<>", "{}" },
        default   = "None",
        seperator = true,
        callback  = function(v) flags.esp_text_surround = v end
    })

    secSettings:slider({
        name      = "Flag Font Size",
        min       = 6,
        max       = 24,
        interval  = 1,
        default   = 10,
        seperator = true,
        callback  = function(v) flags.esp_flag_size = v end
    })

    secSettings:dropdown({
        name      = "Flag Surround",
        items     = { "None", "[]", "()", "<>", "{}" },
        default   = "[]",
        seperator = true,
        callback  = function(v) flags.esp_flag_surround = v end
    })

    secSettings:toggle({
        name      = "Scale With Distance",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_distance_scaling = v end
    })

    secSettings:slider({
        name      = "Reference Distance",
        min       = 10,
        max       = 300,
        interval  = 5,
        default   = 60,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.esp_distance_ref = v end
    })

    secSettings:toggle({
        name      = "Team Check (Ignore Teammates)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_team_check = v end
    })

    secSettings:slider({
        name      = "Max Render Distance",
        min       = 50,
        max       = 2000,
        interval  = 25,
        default   = 1500,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.esp_max_distance = v end
    })
end

do
    local col1 = espChamsTab:column({})
    local secChams = col1:section({ name = "Enemy Chams Suite", default = true, icon = "rbxassetid://6031075931" })

    secChams:toggle({
        name      = "Enable Enemy Chams",
        default   = false,
        seperator = true,
        callback  = function(v) flags.chams_enabled = v end
    })

    secChams:dropdown({
        name      = "Chams Kind",
        items     = { "Highlight", "Legacy", "ForceField", "Glass", "Neon" },
        default   = "Highlight",
        seperator = true,
        callback  = function(v) flags.chams_kind = v end
    })

    local cFill = secChams:toggle({
        name      = "Chams Fill",
        default   = false,
        seperator = true,
        callback  = function(v) flags.chams_fill_enabled = v end
    })
    cFill:colorpicker({
        name     = "Fill Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.chams_fill_color = c end
    })

    secChams:slider({
        name      = "Fill Transparency",
        min       = 0,
        max       = 100,
        interval  = 5,
        default   = 50,
        suffix    = " %",
        seperator = true,
        callback  = function(v) flags.chams_fill_transparency = v / 100 end
    })

    local cOut = secChams:toggle({
        name      = "Chams Outline",
        default   = false,
        seperator = true,
        callback  = function(v) flags.chams_outline_enabled = v end
    })
    cOut:colorpicker({
        name     = "Outline Color",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.chams_outline_color = c end
    })

    secChams:slider({
        name      = "Outline Transparency",
        min       = 0,
        max       = 100,
        interval  = 5,
        default   = 0,
        suffix    = " %",
        seperator = true,
        callback  = function(v) flags.chams_outline_transparency = v / 100 end
    })

    local cGlow = secChams:toggle({
        name      = "Chams Glow",
        default   = false,
        seperator = true,
        callback  = function(v) flags.chams_glow = v end
    })
    cGlow:colorpicker({
        name     = "Glow Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.chams_glow_color = c end
    })

    secChams:toggle({
        name      = "Visible Depth Check",
        default   = false,
        seperator = true,
        callback  = function(v) flags.chams_visible_only = v end
    })

    local col2 = espChamsTab:column({})
    local secSkel = col2:section({ name = "Skeleton & Head Marker", default = true, icon = "rbxassetid://6031075931" })

    local skelTog = secSkel:toggle({
        name      = "Skeleton ESP",
        default   = false,
        seperator = true,
        callback  = function(v) flags.skeleton_enabled = v end
    })
    skelTog:colorpicker({
        name     = "Skeleton Color",
        color    = Color3.fromRGB(255, 255, 255),
        callback = function(c) flags.skeleton_color = c end
    })

    secSkel:slider({
        name      = "Skeleton Thickness",
        min       = 1,
        max       = 6,
        interval  = 1,
        default   = 1,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.skeleton_thickness = v end
    })

    local hmTog = secSkel:toggle({
        name      = "Head Marker",
        default   = false,
        seperator = true,
        callback  = function(v) flags.head_marker_enabled = v end
    })
    hmTog:colorpicker({
        name     = "Head Marker Color",
        color    = Color3.fromRGB(255, 50, 50),
        callback = function(c) flags.head_marker_color = c end
    })

    secSkel:dropdown({
        name      = "Head Marker Shape",
        items     = { "Circle", "Cross", "Diamond" },
        default   = "Circle",
        seperator = true,
        callback  = function(v) flags.head_marker_shape = v end
    })

    secSkel:toggle({
        name      = "Head Marker Filled",
        default   = false,
        seperator = true,
        callback  = function(v) flags.head_marker_filled = v end
    })

    local hmOut = secSkel:toggle({
        name      = "Head Marker Outline",
        default   = false,
        seperator = true,
        callback  = function(v) flags.head_marker_outline = v end
    })
    hmOut:colorpicker({
        name     = "HM Outline Color",
        color    = Color3.fromRGB(0, 0, 0),
        callback = function(c) flags.head_marker_outline_color = c end
    })

    local arrTog = secSkel:toggle({
        name      = "Off-Screen Arrows",
        default   = false,
        seperator = true,
        callback  = function(v) flags.offscreen_arrows = v end
    })
    arrTog:colorpicker({
        name     = "Arrow Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.arrow_color = c end
    })

    secSkel:slider({
        name      = "Arrow Radius",
        min       = 50,
        max       = 400,
        interval  = 10,
        default   = 150,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.arrow_radius = v end
    })
end

do
    local col1 = espTracersTab:column({})
    local secTracer = col1:section({ name = "Tracers Suite", default = true, icon = "rbxassetid://6031075931" })

    local trTog = secTracer:toggle({
        name      = "Enable Tracer",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_tracers = v end
    })
    trTog:colorpicker({
        name     = "Tracer Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.esp_tracer_color = c end
    })

    secTracer:dropdown({
        name      = "From (Origin)",
        items     = { "Bottom", "Center", "Top", "Mouse" },
        default   = "Bottom",
        seperator = true,
        callback  = function(v) flags.esp_tracer_origin = v end
    })

    secTracer:dropdown({
        name      = "To (Target)",
        items     = { "Feet", "Head" },
        default   = "Feet",
        seperator = true,
        callback  = function(v) flags.esp_tracer_target = v end
    })

    secTracer:slider({
        name      = "Tracer Thickness",
        min       = 1,
        max       = 6,
        interval  = 1,
        default   = 1,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.esp_tracer_thickness = v end
    })

    local trOut = secTracer:toggle({
        name      = "Tracer Outline",
        default   = false,
        seperator = true,
        callback  = function(v) flags.esp_tracer_outline = v end
    })
    trOut:colorpicker({
        name     = "Tracer Outline Color",
        color    = Color3.fromRGB(0, 0, 0),
        callback = function(c) flags.esp_tracer_outline_color = c end
    })

    secTracer:slider({
        name      = "Outline Thickness",
        min       = 1,
        max       = 6,
        interval  = 1,
        default   = 1,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.esp_tracer_outline_thickness = v end
    })

    local col2 = espTracersTab:column({})
    local secBeams = col2:section({ name = "Bullet & Impact Tracers", default = true, icon = "rbxassetid://6031075931" })

    local beamTog = secBeams:toggle({
        name      = "Bullet Tracers (Beams)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.bullet_tracers_enabled = v end
    })
    beamTog:colorpicker({
        name     = "Beam Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c) flags.bullet_tracer_color = c end
    })

    local localBeam = secBeams:toggle({
        name      = "Local Bullet Beams",
        default   = false,
        seperator = true,
        callback  = function(v) flags.local_bullet_beams = v end
    })
    localBeam:colorpicker({
        name     = "Local Beam Color",
        color    = Color3.fromRGB(0, 255, 200),
        callback = function(c) flags.local_beam_color = c end
    })

    secBeams:slider({
        name      = "Beam Lifetime",
        min       = 0.5,
        max       = 5,
        interval  = 0.1,
        default   = 1.5,
        suffix    = " s",
        seperator = true,
        callback  = function(v) flags.bullet_tracer_lifetime = v end
    })

    secBeams:slider({
        name      = "Beam Width",
        min       = 0.5,
        max       = 4,
        interval  = 0.1,
        default   = 1.2,
        suffix    = " px",
        seperator = true,
        callback  = function(v) flags.bullet_tracer_width = v end
    })

    local impTog = secBeams:toggle({
        name      = "Bullet Impact Markers",
        default   = false,
        seperator = true,
        callback  = function(v) flags.impact_markers = v end
    })
    impTog:colorpicker({
        name     = "Impact Color",
        color    = Color3.fromRGB(255, 50, 50),
        callback = function(c) flags.impact_color = c end
    })
end

local miscMoveTab, miscAutoTab, miscExploitsTab = window:tab({
    name = "misc",
    icon = "rbxassetid://10709769508",
    tabs = { "Movement", "Automation", "Exploits" }
})

do
    local col1 = miscMoveTab:column({})
    local secGround = col1:section({ name = "Ground Movement", default = true, icon = "rbxassetid://6031075931" })

    secGround:toggle({
        name      = "Enable WalkSpeed Multiplier",
        default   = false,
        seperator = true,
        callback  = function(v) movementState.WalkSpeedEnabled = v end
    })

    secGround:slider({
        name      = "Walk Speed Multiplier",
        min       = 1.0,
        max       = 10.0,
        interval  = 0.1,
        default   = 1.5,
        suffix    = "x",
        seperator = true,
        callback  = function(v) movementState.WalkSpeedMult = v end
    })

    secGround:toggle({
        name      = "Noclip",
        default   = false,
        seperator = true,
        callback  = function(v) movementState.NoclipEnabled = v end
    })

    secGround:toggle({
        name      = "Auto Bunnyhop (B-Hop)",
        default   = false,
        seperator = true,
        callback  = function(v) movementState.BHopEnabled = v end
    })

    local col2 = miscMoveTab:column({})
    local secAir = col2:section({ name = "Flight & Jump", default = true, icon = "rbxassetid://6031075931" })

    secAir:toggle({
        name      = "Flight / Fly Hack",
        default   = false,
        seperator = true,
        callback  = function(v) movementState.FlightEnabled = v end
    })

    secAir:slider({
        name      = "Flight Speed",
        min       = 25,
        max       = 500,
        interval  = 25,
        default   = 100,
        suffix    = " studs/s",
        seperator = true,
        callback  = function(v) movementState.FlightSpeed = v end
    })

    secAir:toggle({
        name      = "Infinite Double Jumps",
        default   = false,
        seperator = true,
        callback  = function(v) movementState.DoubleJump = v end
    })
end

do
    local col1 = miscAutoTab:column({})
    local secLoadout = col1:section({ name = "Auto Loadout (Pre-Round)", default = true, icon = "rbxassetid://6031075931" })

    secLoadout:toggle({
        name      = "Enable Auto Loadout",
        default   = false,
        seperator = true,
        callback  = function(v) flags.auto_loadout_enabled = v end
    })

    secLoadout:dropdown({
        name      = "Slot 1 (Primary)",
        items     = { "Assault Rifle", "Sniper", "Shotgun", "Burst Rifle", "Minigun", "Paintball Gun" },
        default   = "Assault Rifle",
        seperator = true,
        callback  = function(v) flags.loadout_slot1 = v end
    })

    secLoadout:dropdown({
        name      = "Slot 2 (Secondary)",
        items     = { "Pistol", "Revolver", "SMG", "Uzi", "Wildcat" },
        default   = "Pistol",
        seperator = true,
        callback  = function(v) flags.loadout_slot2 = v end
    })

    secLoadout:dropdown({
        name      = "Slot 3 (Melee)",
        items     = { "Katana", "Knife", "Bat", "Fists", "Scythe" },
        default   = "Katana",
        seperator = true,
        callback  = function(v) flags.loadout_slot3 = v end
    })

    secLoadout:dropdown({
        name      = "Slot 4 (Utility)",
        items     = { "Grenade", "Smoke Grenade", "Flashbang", "Medkit", "Subspace Tripmine" },
        default   = "Grenade",
        seperator = true,
        callback  = function(v) flags.loadout_slot4 = v end
    })

    secLoadout:toggle({
        name      = "Auto Buy Ammunition",
        default   = false,
        seperator = true,
        callback  = function(v) flags.auto_buy_ammo = v end
    })

    local col2 = miscAutoTab:column({})
    local secStaff = col2:section({ name = "Staff Detector & Protection", default = true, icon = "rbxassetid://6031075931" })

    secStaff:toggle({
        name      = "Detect Staff / Admins",
        default   = false,
        seperator = true,
        callback  = function(v) flags.staff_detector = v end
    })

    secStaff:dropdown({
        name      = "Staff Detection Action",
        items     = { "Notify", "Server Hop", "Disconnect" },
        default   = "Notify",
        seperator = true,
        callback  = function(v) flags.staff_action = v end
    })
end

do
    local col1 = miscExploitsTab:column({})
    local secExp = col1:section({ name = "Exploits Suite", default = true, icon = "rbxassetid://6031075931" })

    secExp:toggle({
        name      = "Arcade Auto Respawn",
        default   = false,
        seperator = true,
        callback  = function(v) flags.arcade_respawn = v end
    })
end

local charDesyncTab
local charFPTab, charAnglesTab = window:tab({
    name = "character",
    icon = "rbxassetid://10747373176",
    tabs = { "Fake Position", "Angles" }
})

do
    local col1 = charFPTab:column({})
    local secFP = col1:section({ name = "Fake Position Engine", default = true, icon = "rbxassetid://6031075931" })

    secFP:toggle({
        name      = "Enable Fake Position (Underground)",
        default   = false,
        seperator = true,
        callback  = function(v) setFakePosition(v) end
    })

    secFP:keybind({
        name     = "Toggle Keybind",
        mode     = "Toggle",
        default  = Enum.KeyCode.X,
        callback = function() getgenv().ToggleFakePosition() end
    })

    secFP:slider({
        name      = "Underground Depth",
        min       = 1.0,
        max       = 25.0,
        interval  = 0.2,
        default   = 5.8,
        suffix    = " studs",
        seperator = true,
        callback  = function(v)
            flags.fake_position_depth = v
            fakePos.Depth = v
            getgenv().SetFakePositionDepth(v)
        end
    })

    secFP:toggle({
        name      = "Dynamic Walk (WASD Smooth)",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.WalkMode = v end
    })

    secFP:toggle({
        name      = "Surface Camera Elevation",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.SurfaceCamera = v end
    })

    secFP:toggle({
        name      = "Auto Noclip Underground",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.AutoNoclip = v end
    })

    secFP:toggle({
        name      = "Auto Handoff On Shoot",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.AutoHandoff = v end
    })

    local col2 = charFPTab:column({})
    local secFPCloak = col2:section({ name = "Desync Cloak & Visualizer", default = true, icon = "rbxassetid://6031075931" })

    local ghostTog = secFPCloak:toggle({
        name      = "Visualise Fake Position (Ghost)",
        default   = false,
        seperator = true,
        callback  = function(v)
            fakePos.VisualizerEnabled = v
            updateGhostVisualizer()
        end
    })
    ghostTog:colorpicker({
        name     = "Ghost Color",
        color    = Color3.fromRGB(0, 162, 255),
        callback = function(c)
            fakePos.VisualizerColor = c
            updateGhostVisualizer()
        end
    })

    secFPCloak:toggle({
        name      = "Panic Jitter Mode (Anti-Aimbot)",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.Panic = v end
    })

    secFPCloak:slider({
        name      = "Panic X Min Range",
        min       = -15,
        max       = 0,
        interval  = 1,
        default   = -5,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) fakePos.PanicMinX = v end
    })

    secFPCloak:slider({
        name      = "Panic X Max Range",
        min       = 0,
        max       = 15,
        interval  = 1,
        default   = 5,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) fakePos.PanicMaxX = v end
    })

    secFPCloak:toggle({
        name      = "Panic Z Jitter Axis",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.PanicZ = v end
    })

    secFPCloak:toggle({
        name      = "Hide Character Meshes",
        default   = false,
        seperator = true,
        callback  = function(v)
            fakePos.HideMeshes = v
            getgenv().SetFakePositionHideMesh(v)
        end
    })

    secFPCloak:toggle({
        name      = "Freeze Desync Animation Pose",
        default   = false,
        seperator = true,
        callback  = function(v)
            fakePos.AnimationDesync = v
            if fakePos.Enabled then
                if v then playAnimDesync() else stopAnimDesync() end
            end
        end
    })

    secFPCloak:toggle({
        name      = "Zero Assembly Velocity",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.ZeroVelocity = v end
    })
end

do
    local col1 = charAnglesTab:column({})
    local secAngles = col1:section({ name = "Pitch & Yaw Manipulation", default = true, icon = "rbxassetid://6031075931" })

    secAngles:toggle({
        name      = "Invert Head Pitch (Anti-Headshot)",
        default   = false,
        seperator = true,
        callback  = function(v) fakePos.InvertPitch = v end
    })

    secAngles:slider({
        name      = "Custom Pitch Angle",
        min       = -89,
        max       = 89,
        interval  = 1,
        default   = -89,
        suffix    = " deg",
        seperator = true,
        callback  = function(v) fakePos.CustomPitch = v end
    })

    secAngles:slider({
        name      = "Custom Yaw Angle",
        min       = 0,
        max       = 360,
        interval  = 5,
        default   = 0,
        suffix    = " deg",
        seperator = true,
        callback  = function(v) fakePos.CustomYaw = v end
    })

    local col2 = charAnglesTab:column({})
    local secHitbox = col2:section({ name = "Hitbox Orientation Desync", default = true, icon = "rbxassetid://6031075931" })

    secHitbox:dropdown({
        name      = "Hitbox Preset",
        items     = { "Inverted Pitch (-89)", "Zero Pitch", "Backward Look", "Spinbot" },
        default   = "Inverted Pitch (-89)",
        seperator = true,
        callback  = function(v)
            if v == "Inverted Pitch (-89)" then
                fakePos.InvertPitch = true
            elseif v == "Zero Pitch" then
                fakePos.InvertPitch = false
                fakePos.CustomPitch = 0
            elseif v == "Backward Look" then
                fakePos.InvertPitch = false
                fakePos.CustomYaw = 180
            end
        end
    })

    secHitbox:slider({
        name      = "Spinbot Yaw Speed",
        min       = 1,
        max       = 50,
        interval  = 1,
        default   = 15,
        seperator = true,
        callback  = function(v) flags.antiaim_spin_speed = v end
    })
end

do
    charDesyncTab = charAnglesTab
    local col1 = charDesyncTab:column({})
    local secDesync = col1:section({ name = "Subterranean & Void Desync", default = true, icon = "rbxassetid://6031075931" })

    secDesync:dropdown({
        name      = "Desync Mode",
        items     = { "Position Desync V2", "Voidspam Desync", "Lite Desync" },
        default   = "Position Desync V2",
        seperator = true,
        callback  = function(v) fakePos.DesyncMode = v end
    })

    secDesync:toggle({
        name      = "Auto Void On Low HP (< 25 HP)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.auto_void_low_hp = v end
    })

    secDesync:toggle({
        name      = "Melee Underground Strike",
        default   = false,
        seperator = true,
        callback  = function(v) flags.melee_underground_strike = v end
    })

    secDesync:slider({
        name      = "Melee Desync Reach",
        min       = 5,
        max       = 30,
        interval  = 1,
        default   = 18,
        suffix    = " studs",
        seperator = true,
        callback  = function(v) flags.melee_reach = v end
    })

    local col2 = charDesyncTab:column({})
    local secLag = col2:section({ name = "Packet Choking (Fake Lag)", default = true, icon = "rbxassetid://6031075931" })

    secLag:toggle({
        name      = "Fake Lag / Choke Packets",
        default   = false,
        seperator = true,
        callback  = function(v) flags.fakelag_enabled = v end
    })

    secLag:slider({
        name      = "Choke Limit",
        min       = 1,
        max       = 14,
        interval  = 1,
        default   = 6,
        suffix    = " ticks",
        seperator = true,
        callback  = function(v) flags.fakelag_choke = v end
    })

    secLag:dropdown({
        name      = "Lag Mode",
        items     = { "Fluctuate", "Static", "Adaptive (Peak On Shoot)" },
        default   = "Fluctuate",
        seperator = true,
        callback  = function(v) flags.fakelag_mode = v end
    })

    secLag:toggle({
        name      = "Break Lag Comp (LC Breaker)",
        default   = false,
        seperator = true,
        callback  = function(v) flags.fakelag_break_lc = v end
    })
end


window:seperator({ name = "other" })

local configMainTab, settingsMainTab = window:tab({
    name = "configs",
    icon = "rbxassetid://10734950309",
    tabs = { "configs", "settings" }
})

do
    local col1 = configMainTab:column({})
    local secConfigList = col1:section({ name = "Saved Configs", size = 1, default = true, icon = "rbxassetid://139628202576511" })
    
    local cfgList
    cfgList = secConfigList:list({
        options = { "default" },
        default = "default",
        flag = "selected_config_name",
        callback = function(option)
            flags.selected_config_name = option
        end
    })

    local function refreshConfigs()
        pcall(function()
            if not isfolder or not listfiles then return end
            if not isfolder("sleepy") then makefolder("sleepy") end
            if not isfolder("sleepy/configs") then makefolder("sleepy/configs") end
            local files = listfiles("sleepy/configs")
            local list = {}
            for _, f in ipairs(files) do
                local name = tostring(f):gsub("sleepy/configs[\\/]", ""):gsub("sleepy[\\/]configs[\\/]", ""):gsub(".cfg", ""):gsub(".json", "")
                table.insert(list, name)
            end
            if #list == 0 then table.insert(list, "default") end
            if cfgList and cfgList.refresh_options then
                cfgList.refresh_options(list)
            end
        end)
    end

    local col2 = configMainTab:column({})
    local secConfigActions = col2:section({ name = "Config Actions", size = 1, default = true, icon = "rbxassetid://129380150574313" })
    
    secConfigActions:textbox({
        name = "Config Name",
        default = "",
        seperator = true,
        callback = function(t)
            flags.config_custom_name = t
        end
    })

    secConfigActions:button({
        name = "Save Config",
        callback = function()
            local cname = flags.config_custom_name
            if not cname or #cname == 0 then cname = flags.selected_config_name end
            if not cname or #cname == 0 then cname = "default" end
            pcall(function()
                if not isfolder("sleepy") then makefolder("sleepy") end
                if not isfolder("sleepy/configs") then makefolder("sleepy/configs") end
                local data = Library:get_config()
                writefile("sleepy/configs/" .. cname .. ".cfg", data)
                refreshConfigs()
                if Library.notifications then
                    Library.notifications:create_notification({
                        name = "Configs",
                        info = "Saved config: " .. cname,
                        lifetime = 3
                    })
                end
            end)
        end
    })

    secConfigActions:button({
        name = "Load Config",
        callback = function()
            local cname = flags.selected_config_name or flags.config_custom_name or "default"
            pcall(function()
                local path = "sleepy/configs/" .. cname .. ".cfg"
                if isfile and isfile(path) then
                    local data = readfile(path)
                    Library:load_config(data)
                    if Library.notifications then
                        Library.notifications:create_notification({
                            name = "Configs",
                            info = "Loaded config: " .. cname,
                            lifetime = 3
                        })
                    end
                else
                    warn("[Sleepy Hub] Config file not found: " .. path)
                end
            end)
        end
    })

    secConfigActions:button({
        name = "Delete Config",
        callback = function()
            local cname = flags.selected_config_name
            if not cname or #cname == 0 or cname == "default" then return end
            pcall(function()
                local path = "sleepy/configs/" .. cname .. ".cfg"
                if isfile and isfile(path) then
                    delfile(path)
                    refreshConfigs()
                    if Library.notifications then
                        Library.notifications:create_notification({
                            name = "Configs",
                            info = "Deleted config: " .. cname,
                            lifetime = 3
                        })
                    end
                end
            end)
        end
    })

    secConfigActions:button({
        name = "Export to Clipboard",
        callback = function()
            pcall(function()
                if setclipboard then
                    setclipboard(Library:get_config())
                    if Library.notifications then
                        Library.notifications:create_notification({
                            name = "Configs",
                            info = "Config copied to clipboard!",
                            lifetime = 3
                        })
                    end
                end
            end)
        end
    })

    secConfigActions:button({
        name = "Import from Clipboard",
        callback = function()
            pcall(function()
                if getclipboard then
                    local clip = getclipboard()
                    if clip and #clip > 0 then
                        Library:load_config(clip)
                        if Library.notifications then
                            Library.notifications:create_notification({
                                name = "Configs",
                                info = "Config loaded from clipboard!",
                                lifetime = 3
                            })
                        end
                    end
                end
            end)
        end
    })

    task.defer(refreshConfigs)
end

do
    local col1 = settingsMainTab:column({})
    local secTheme = col1:section({ name = "Menu Theme & Visuals", size = 1, default = true, icon = "rbxassetid://6031075931" })

    secTheme:colorpicker({
        name = "Accent Color",
        color = Color3.fromRGB(0, 162, 255),
        callback = function(c)
            Library:update_theme("accent", c)
        end
    })

    secTheme:keybind({
        name = "Menu Toggle Keybind",
        default = Enum.KeyCode.RightShift,
        mode = "Toggle",
        callback = function(state)
            if window and window.toggle_menu then
                window.toggle_menu(state)
            end
        end
    })

    secTheme:toggle({
        name = "Show Keybinds Widget",
        default = false,
        seperator = true,
        callback = function(v)
            flags.show_keybinds_widget = v
            pcall(function()
                local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
                local kb = coreGui:FindFirstChild("_MeowKeybindsWidget")
                if kb then kb.Enabled = v end
            end)
        end
    })

    secTheme:toggle({
        name = "Show Music Player",
        default = false,
        seperator = true,
        callback = function(v)
            flags.show_music_player = v
            pcall(function()
                local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
                local mp = coreGui:FindFirstChild("_MeowMusicPlayer")
                if mp then mp.Enabled = v end
            end)
        end
    })

    local col2 = settingsMainTab:column({})
    local secUtils = col2:section({ name = "Game Utilities", size = 1, default = true, icon = "rbxassetid://6031075931" })

    secUtils:button({
        name = "Rejoin Server",
        callback = function()
            pcall(function()
                game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
            end)
        end
    })

    secUtils:button({
        name = "Server Hop",
        callback = function()
            pcall(function()
                local ts = game:GetService("TeleportService")
                local http = game:GetService("HttpService")
                local servers = http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
                for _, s in ipairs(servers.data) do
                    if s.playing < s.maxPlayers and s.id ~= game.JobId then
                        ts:TeleportToPlaceInstance(game.PlaceId, s.id, lp)
                        break
                    end
                end
            end)
        end
    })

    secUtils:button({
        name = "Copy Discord Invite",
        callback = function()
            pcall(function()
                if setclipboard then
                    setclipboard("https://discord.gg/sleepy")
                    if Library.notifications then
                        Library.notifications:create_notification({
                            name = "Discord",
                            info = "Invite copied to clipboard!",
                            lifetime = 3
                        })
                    end
                end
            end)
        end
    })

    secUtils:button({
        name = "Unload Cheat",
        callback = function()
            pcall(function()
                if Library and Library.items then
                    Library.items:Destroy()
                end
                if shared.MeowCosmeticsGui then
                    shared.MeowCosmeticsGui:Destroy()
                end
                local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
                local pill = coreGui:FindFirstChild("_MeowCosmeticPill")
                if pill then pill:Destroy() end
                meowState.Destroyed = true
            end)
        end
    })
end

Library:init_config(window)


initProceduralDrawings()

local stepConn = RunService.Heartbeat:Connect(function()
    if meowState.Destroyed then return end
    get_target()
    runCombatAimbot()
    runMeleeAura()
    updateTargetVisuals()
    updateWeaponVisuals()
    runAutoLoadout()
    runAutoQueue()
    runBunnyHop()
    runSpoofers()
end)

local renderConn = RunService.RenderStepped:Connect(function(dt)
    if meowState.Destroyed then return end
    runAntiAim()
    updateEsp()
    updateChams()
    updateCrosshair()
    updateFovCircles()
    updateBulletTracers()
    updateCameraAndWorld(dt)
    updateWorldLighting(dt)
end)

task.spawn(function()
    task.wait(0.2)
    pcall(function()
        if Library and Library.items then
            for _, v in ipairs(Library.items:GetDescendants()) do
                if v:IsA("TextButton") then
                    local label = v:FindFirstChildOfClass("TextLabel")
                    if label and label.Text == "main" then
                        if getconnections then
                            for _, conn in ipairs(getconnections(v.MouseButton1Down)) do
                                pcall(function()
                                    local fn = conn.Function
                                    if fn and debug and debug.getupvalues then
                                        for _, u in pairs(debug.getupvalues(fn)) do
                                            if type(u) == "table" and u.open_tab then
                                                u.open_tab()
                                            end
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end
    end)
end)

Library.notifications:create_notification({
    name     = "Skid Hub Rivals",
    info     = "Loaded | RightShift to toggle",
    lifetime = 4
})

print("[Skid Hub Rivals] loaded")

local MusicPlayer = {
    Visible = false,
    Playing = false,
    CurrentTrack = 1,
    Volume = 0.5,
    Shuffle = false,
    RepeatAll = true,
    BassBoost = false,
    NormalMode = true,
    Sound = nil,
    Equalizer = nil,
    Gui = nil,
    MainFrame = nil,
    Playlist = {
        { title = "01 OMFG - Hello", artist = "OMFG", time = "3:44", id = "rbxassetid://110788401793874" },
        { title = "02 heart - myla", artist = "heart", time = "2:15", id = "rbxassetid://71792887446304" },
        { title = "03 no name triad", artist = "triad", time = "2:30", id = "rbxassetid://104949403812182" },
        { title = "04 KING NASIR SONG", artist = "King Nasir", time = "2:45", id = "rbxassetid://76650356472656" },
        { title = "05 Under your spell", artist = "Snow Strippers", time = "2:20", id = "rbxassetid://91007045451630" },
        { title = "06 End of Beginning", artist = "Djo", time = "2:39", id = "rbxassetid://91319037332598" },
        { title = "07 Du Bist Gut Genug", artist = "Bausa", time = "2:48", id = "rbxassetid://85462356235488" },
        { title = "08 IMPOSTER SYNDROME", artist = "Art", time = "2:35", id = "rbxassetid://132298170699457" },
        { title = "09 BABYDOLL", artist = "Ari Abdul", time = "3:01", id = "rbxassetid://127012181396114" },
        { title = "10 RICARDO MILOS (DOTA)", artist = "Basshunter", time = "3:20", id = "rbxassetid://78478068056253" },
        { title = "11 TERRANOVA 🔥", artist = "Terranova", time = "2:50", id = "rbxassetid://82746224492420" },
        { title = "12 MIRROR DEMO", artist = "Mirror", time = "2:15", id = "rbxassetid://124497261394793" },
        { title = "13 RAMPAGE", artist = "Jugsta", time = "2:10", id = "rbxassetid://15689453751" },
        { title = "14 Molchat Doma - Sudno (Vessel)", artist = "Molchat Doma", time = "2:21", id = "rbxassetid://9048375035" },
        { title = "15 Metamorphosis", artist = "INTERWORLD", time = "2:23", id = "rbxassetid://9045763048" },
        { title = "16 Midnight City", artist = "M83", time = "4:03", id = "rbxassetid://1837879082" },
        { title = "17 Tokyo Drift", artist = "Teriyaki Boyz", time = "4:15", id = "rbxassetid://1843404009" },
        { title = "18 After Dark", artist = "Mr. Kitty", time = "4:17", id = "rbxassetid://6913550904" },
        { title = "19 Resonance", artist = "HOME", time = "3:32", id = "rbxassetid://5410086218" },
        { title = "20 Murder In My Mind", artist = "KORDHELL", time = "2:25", id = "rbxassetid://9048375035" },
        { title = "21 Close Eyes", artist = "DVRST", time = "2:12", id = "rbxassetid://9043887091" },
        { title = "22 Neon Blade", artist = "MoonDeity", time = "4:24", id = "rbxassetid://1848354536" },
        { title = "23 Memory Reboot", artist = "VOJ & Narvent", time = "3:29", id = "rbxassetid://7028525146" },
        { title = "24 Sahara", artist = "Hensonn", time = "2:51", id = "rbxassetid://1845554011" },
        { title = "25 GigaChad Theme", artist = "Phonk Remix", time = "2:20", id = "rbxassetid://9045763048" },
        { title = "26 SimpsonWave 1995", artist = "FrankJavCee", time = "2:45", id = "rbxassetid://5410086218" },
        { title = "27 Supernova", artist = "Phonk Edition", time = "3:10", id = "rbxassetid://9048375035" },
        { title = "28 Override", artist = "KSLV Noh", time = "1:55", id = "rbxassetid://9043887091" },
        { title = "29 Live Another Day", artist = "KSLV", time = "2:14", id = "rbxassetid://1848354536" },
        { title = "30 Disaster", artist = "KSLV", time = "2:18", id = "rbxassetid://1843404009" },
        { title = "31 SXND NXDES", artist = "BADTRIP MUSIC", time = "2:04", id = "rbxassetid://7028525146" },
        { title = "32 Montagem Mysterious", artist = "Phonk Drift", time = "2:31", id = "rbxassetid://9045763048" },
        { title = "33 Automotivo Bibi Fogosa", artist = "Bibi Babydoll", time = "2:00", id = "rbxassetid://1837879082" },
        { title = "34 Brazilian Phonk Mano", artist = "Slowed", time = "2:22", id = "rbxassetid://6913550904" },
        { title = "35 Vendetta", artist = "MUPP & Sadfriendd", time = "1:47", id = "rbxassetid://5409894140" },
        { title = "36 Wake Up!", artist = "MoonDeity", time = "2:15", id = "rbxassetid://9048375035" },
        { title = "37 Lovely Bastards", artist = "ZWE1HVNDXR", time = "1:58", id = "rbxassetid://9043887091" },
        { title = "38 Smoke", artist = "Cowbell Cult", time = "2:08", id = "rbxassetid://1845554011" },
        { title = "39 North Face", artist = "RXDXVIL", time = "2:12", id = "rbxassetid://5410086218" },
        { title = "40 Warning", artist = "MC Orsen", time = "2:37", id = "rbxassetid://1843404009" },
        { title = "41 Dark Beach", artist = "Pastel Ghost", time = "3:42", id = "rbxassetid://1848354536" },
        { title = "42 The Perfect Girl", artist = "Mareux", time = "3:14", id = "rbxassetid://7028525146" },
        { title = "43 Transgender", artist = "Crystal Castles", time = "3:05", id = "rbxassetid://9045763048" },
        { title = "44 Suffocation", artist = "Crystal Castles", time = "4:02", id = "rbxassetid://1837879082" },
        { title = "45 Dream Space", artist = "DVRST", time = "2:52", id = "rbxassetid://6913550904" },
        { title = "46 Rapture", artist = "INTERWORLD", time = "2:30", id = "rbxassetid://5410086218" },
        { title = "47 Sahara Slowed", artist = "Hensonn", time = "3:20", id = "rbxassetid://9048375035" },
        { title = "48 Shadow", artist = "ONIMXRU & SMITHMANE", time = "2:06", id = "rbxassetid://9043887091" },
        { title = "49 S.X.N.D. N.X.D.E.S.", artist = "Sped Up", time = "1:45", id = "rbxassetid://1845554011" },
        { title = "50 Neon Blade Slowed", artist = "MoonDeity", time = "4:55", id = "rbxassetid://1848354536" }
    }
}

local function initMusicPlayer()
    local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
    local soundService = cloneref and cloneref(game:GetService("SoundService")) or game:GetService("SoundService")

    local sound = Instance.new("Sound")
    sound.Name = "_MeowMusicTrack"
    sound.Volume = MusicPlayer.Volume
    sound.Looped = not MusicPlayer.RepeatAll
    sound.Parent = soundService
    MusicPlayer.Sound = sound

    local eq = Instance.new("EqualizerSoundEffect")
    eq.Name = "_MeowBassBoost"
    eq.LowGain = 0
    eq.MidGain = 0
    eq.HighGain = 0
    eq.Enabled = false
    eq.Parent = sound
    MusicPlayer.Equalizer = eq

    local sg = Instance.new("ScreenGui")
    sg.Name = "_MeowMusicPlayerGui"
    sg.ResetOnSpawn = false
    sg.DisplayOrder = 1000
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() sg.Parent = coreGui end)
    if not sg.Parent then
        pcall(function() sg.Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 0.5) end)
    end
    MusicPlayer.Gui = sg
    shared.MeowMusicPlayer = MusicPlayer

    local main = Instance.new("Frame")
    main.Name = "MusicPlayerFrame"
    main.Size = UDim2.fromOffset(296, 475)
    main.Position = UDim2.new(1, -315, 0, 20)
    main.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
    main.BorderSizePixel = 0
    main.Visible = false
    main.ZIndex = 500
    main.Parent = sg
    MusicPlayer.MainFrame = main

    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", main)
    stroke.Color = Color3.fromRGB(29, 31, 39)
    stroke.Thickness = 1

    local dragging, dragStart, startPos
    main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 32)
    topBar.BackgroundTransparency = 1
    topBar.Parent = main

    local blueDot = Instance.new("Frame")
    blueDot.Size = UDim2.fromOffset(6, 6)
    blueDot.Position = UDim2.fromOffset(12, 13)
    blueDot.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    blueDot.BorderSizePixel = 0
    blueDot.Parent = topBar
    Instance.new("UICorner", blueDot).CornerRadius = UDim.new(1, 0)

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.fromOffset(90, 32)
    titleLabel.Position = UDim2.fromOffset(24, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "Music Player"
    titleLabel.TextColor3 = Color3.fromRGB(235, 238, 245)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 12
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = topBar

    local songCountLabel = Instance.new("TextLabel")
    songCountLabel.Size = UDim2.fromOffset(70, 32)
    songCountLabel.Position = UDim2.new(1, -125, 0, 0)
    songCountLabel.BackgroundTransparency = 1
    songCountLabel.Text = #MusicPlayer.Playlist .. " songs"
    songCountLabel.TextColor3 = Color3.fromRGB(120, 125, 138)
    songCountLabel.Font = Enum.Font.Gotham
    songCountLabel.TextSize = 10
    songCountLabel.TextXAlignment = Enum.TextXAlignment.Right
    songCountLabel.Parent = topBar

    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.fromOffset(20, 20)
    minBtn.Position = UDim2.new(1, -48, 0, 6)
    minBtn.BackgroundColor3 = Color3.fromRGB(24, 26, 33)
    minBtn.Text = "-"
    minBtn.TextColor3 = Color3.fromRGB(160, 165, 175)
    minBtn.Font = Enum.Font.GothamBold
    minBtn.TextSize = 12
    minBtn.Parent = topBar
    Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 4)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(20, 20)
    closeBtn.Position = UDim2.new(1, -24, 0, 6)
    closeBtn.BackgroundColor3 = Color3.fromRGB(24, 26, 33)
    closeBtn.Text = "x"
    closeBtn.TextColor3 = Color3.fromRGB(160, 165, 175)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 11
    closeBtn.Parent = topBar
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, 0, 1, -32)
    contentFrame.Position = UDim2.fromOffset(0, 32)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent = main

    local minimized = false
    minBtn.MouseButton1Click:Connect(function()
        minimized = not minimized
        contentFrame.Visible = not minimized
        main.Size = minimized and UDim2.fromOffset(296, 32) or UDim2.fromOffset(296, 475)
        minBtn.Text = minimized and "+" or "-"
    end)
    closeBtn.MouseButton1Click:Connect(function()
        main.Visible = false
    end)

    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -20, 0, 64)
    card.Position = UDim2.fromOffset(10, 4)
    card.BackgroundColor3 = Color3.fromRGB(18, 19, 25)
    card.BorderSizePixel = 0
    card.Parent = contentFrame
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = Color3.fromRGB(28, 30, 40)
    cardStroke.Thickness = 1

    local album = Instance.new("Frame")
    album.Size = UDim2.fromOffset(46, 46)
    album.Position = UDim2.fromOffset(9, 9)
    album.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
    album.BorderSizePixel = 0
    album.Parent = card
    Instance.new("UICorner", album).CornerRadius = UDim.new(0, 6)
    local albumStroke = Instance.new("UIStroke", album)
    albumStroke.Color = Color3.fromRGB(35, 38, 50)
    albumStroke.Thickness = 1

    local waveLabel = Instance.new("TextLabel")
    waveLabel.Size = UDim2.new(1, -4, 0, 12)
    waveLabel.Position = UDim2.new(0, 2, 1, -14)
    waveLabel.BackgroundTransparency = 1
    waveLabel.Text = "........"
    waveLabel.TextColor3 = Color3.fromRGB(0, 162, 255)
    waveLabel.Font = Enum.Font.GothamBold
    waveLabel.TextSize = 10
    waveLabel.Parent = album

    local trackTitle = Instance.new("TextLabel")
    trackTitle.Size = UDim2.new(1, -70, 0, 16)
    trackTitle.Position = UDim2.fromOffset(64, 10)
    trackTitle.BackgroundTransparency = 1
    trackTitle.Text = MusicPlayer.Playlist[1].title
    trackTitle.TextColor3 = Color3.fromRGB(245, 248, 255)
    trackTitle.Font = Enum.Font.GothamBold
    trackTitle.TextSize = 12
    trackTitle.TextXAlignment = Enum.TextXAlignment.Left
    trackTitle.TextTruncate = Enum.TextTruncate.AtEnd
    trackTitle.Parent = card

    local trackStatus = Instance.new("TextLabel")
    trackStatus.Size = UDim2.new(1, -70, 0, 13)
    trackStatus.Position = UDim2.fromOffset(64, 26)
    trackStatus.BackgroundTransparency = 1
    trackStatus.Text = "ready"
    trackStatus.TextColor3 = Color3.fromRGB(130, 135, 148)
    trackStatus.Font = Enum.Font.Gotham
    trackStatus.TextSize = 10
    trackStatus.TextXAlignment = Enum.TextXAlignment.Left
    trackStatus.Parent = card

    local trackSub = Instance.new("TextLabel")
    trackSub.Size = UDim2.new(1, -70, 0, 12)
    trackSub.Position = UDim2.fromOffset(64, 40)
    trackSub.BackgroundTransparency = 1
    trackSub.Text = "track 1 of " .. #MusicPlayer.Playlist .. " · Community"
    trackSub.TextColor3 = Color3.fromRGB(90, 95, 108)
    trackSub.Font = Enum.Font.Gotham
    trackSub.TextSize = 9
    trackSub.TextXAlignment = Enum.TextXAlignment.Left
    trackSub.Parent = card

    local progressFrame = Instance.new("Frame")
    progressFrame.Size = UDim2.new(1, -20, 0, 16)
    progressFrame.Position = UDim2.fromOffset(10, 74)
    progressFrame.BackgroundTransparency = 1
    progressFrame.Parent = contentFrame

    local curTimeLbl = Instance.new("TextLabel")
    curTimeLbl.Size = UDim2.fromOffset(28, 16)
    curTimeLbl.BackgroundTransparency = 1
    curTimeLbl.Text = "0:00"
    curTimeLbl.TextColor3 = Color3.fromRGB(130, 135, 148)
    curTimeLbl.Font = Enum.Font.Gotham
    curTimeLbl.TextSize = 9
    curTimeLbl.TextXAlignment = Enum.TextXAlignment.Left
    curTimeLbl.Parent = progressFrame

    local totTimeLbl = Instance.new("TextLabel")
    totTimeLbl.Size = UDim2.fromOffset(28, 16)
    totTimeLbl.Position = UDim2.new(1, -28, 0, 0)
    totTimeLbl.BackgroundTransparency = 1
    totTimeLbl.Text = MusicPlayer.Playlist[1].time
    totTimeLbl.TextColor3 = Color3.fromRGB(130, 135, 148)
    totTimeLbl.Font = Enum.Font.Gotham
    totTimeLbl.TextSize = 9
    totTimeLbl.TextXAlignment = Enum.TextXAlignment.Right
    totTimeLbl.Parent = progressFrame

    local progBarBg = Instance.new("TextButton")
    progBarBg.Size = UDim2.new(1, -66, 0, 3)
    progBarBg.Position = UDim2.fromOffset(33, 6)
    progBarBg.BackgroundColor3 = Color3.fromRGB(30, 32, 42)
    progBarBg.Text = ""
    progBarBg.AutoButtonColor = false
    progBarBg.Parent = progressFrame
    Instance.new("UICorner", progBarBg).CornerRadius = UDim.new(1, 0)

    local progFill = Instance.new("Frame")
    progFill.Size = UDim2.new(0, 0, 1, 0)
    progFill.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    progFill.BorderSizePixel = 0
    progFill.Parent = progBarBg
    Instance.new("UICorner", progFill).CornerRadius = UDim.new(1, 0)

    local progDragging = false
    progBarBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            progDragging = true
            if sound.TimeLength > 0 then
                local rel = math.clamp((input.Position.X - progBarBg.AbsolutePosition.X) / progBarBg.AbsoluteSize.X, 0, 1)
                sound.TimePosition = rel * sound.TimeLength
            end
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            progDragging = false
        end
    end)

    local controls = Instance.new("Frame")
    controls.Size = UDim2.new(1, -20, 0, 36)
    controls.Position = UDim2.fromOffset(10, 94)
    controls.BackgroundTransparency = 1
    controls.Parent = contentFrame

    local prevBtn = Instance.new("TextButton")
    prevBtn.Size = UDim2.fromOffset(34, 30)
    prevBtn.Position = UDim2.new(0.5, -60, 0, 3)
    prevBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
    prevBtn.Text = "|<"
    prevBtn.TextColor3 = Color3.fromRGB(190, 195, 208)
    prevBtn.Font = Enum.Font.GothamBold
    prevBtn.TextSize = 11
    prevBtn.Parent = controls
    Instance.new("UICorner", prevBtn).CornerRadius = UDim.new(0, 6)
    local pbStroke = Instance.new("UIStroke", prevBtn)
    pbStroke.Color = Color3.fromRGB(30, 32, 42)
    pbStroke.Thickness = 1

    local playBtn = Instance.new("TextButton")
    playBtn.Size = UDim2.fromOffset(38, 32)
    playBtn.Position = UDim2.new(0.5, -19, 0, 2)
    playBtn.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    playBtn.Text = ">"
    playBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    playBtn.Font = Enum.Font.GothamBold
    playBtn.TextSize = 15
    playBtn.Parent = controls
    Instance.new("UICorner", playBtn).CornerRadius = UDim.new(0, 8)

    local nextBtn = Instance.new("TextButton")
    nextBtn.Size = UDim2.fromOffset(34, 30)
    nextBtn.Position = UDim2.new(0.5, 26, 0, 3)
    nextBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
    nextBtn.Text = ">|"
    nextBtn.TextColor3 = Color3.fromRGB(190, 195, 208)
    nextBtn.Font = Enum.Font.GothamBold
    nextBtn.TextSize = 11
    nextBtn.Parent = controls
    Instance.new("UICorner", nextBtn).CornerRadius = UDim.new(0, 6)
    local nbStroke = Instance.new("UIStroke", nextBtn)
    nbStroke.Color = Color3.fromRGB(30, 32, 42)
    nbStroke.Thickness = 1

    local volFrame = Instance.new("Frame")
    volFrame.Size = UDim2.new(1, -20, 0, 18)
    volFrame.Position = UDim2.fromOffset(10, 136)
    volFrame.BackgroundTransparency = 1
    volFrame.Parent = contentFrame

    local volLabel = Instance.new("TextLabel")
    volLabel.Size = UDim2.fromOffset(45, 18)
    volLabel.BackgroundTransparency = 1
    volLabel.Text = "volume"
    volLabel.TextColor3 = Color3.fromRGB(130, 135, 148)
    volLabel.Font = Enum.Font.Gotham
    volLabel.TextSize = 11
    volLabel.TextXAlignment = Enum.TextXAlignment.Left
    volLabel.Parent = volFrame

    local volBarBg = Instance.new("TextButton")
    volBarBg.Size = UDim2.new(1, -48, 0, 14)
    volBarBg.Position = UDim2.fromOffset(48, 2)
    volBarBg.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
    volBarBg.Text = ""
    volBarBg.AutoButtonColor = false
    volBarBg.Parent = volFrame
    Instance.new("UICorner", volBarBg).CornerRadius = UDim.new(0, 4)
    local vbStroke = Instance.new("UIStroke", volBarBg)
    vbStroke.Color = Color3.fromRGB(28, 30, 40)
    vbStroke.Thickness = 1

    local volFill = Instance.new("Frame")
    volFill.Size = UDim2.new(0.5, 0, 1, 0)
    volFill.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    volFill.BorderSizePixel = 0
    volFill.Parent = volBarBg
    Instance.new("UICorner", volFill).CornerRadius = UDim.new(0, 4)

    local volPctLbl = Instance.new("TextLabel")
    volPctLbl.Size = UDim2.new(1, 0, 1, 0)
    volPctLbl.BackgroundTransparency = 1
    volPctLbl.Text = "50%"
    volPctLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    volPctLbl.Font = Enum.Font.GothamBold
    volPctLbl.TextSize = 10
    volPctLbl.Parent = volBarBg

    local volDragging = false
    local function updateVol(input)
        local rel = math.clamp((input.Position.X - volBarBg.AbsolutePosition.X) / volBarBg.AbsoluteSize.X, 0, 1)
        volFill.Size = UDim2.new(rel, 0, 1, 0)
        MusicPlayer.Volume = rel
        sound.Volume = rel
        volPctLbl.Text = math.floor(rel * 100) .. "%"
    end
    volBarBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            volDragging = true
            updateVol(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            volDragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if volDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateVol(input)
        end
    end)

    local modeRow = Instance.new("Frame")
    modeRow.Size = UDim2.new(1, -20, 0, 24)
    modeRow.Position = UDim2.fromOffset(10, 160)
    modeRow.BackgroundTransparency = 1
    modeRow.Parent = contentFrame

    local function makeModeBtn(x, w, txt, active)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(w, -4, 1, 0)
        b.Position = UDim2.new(x, 2, 0, 0)
        b.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
        b.Text = txt
        b.TextColor3 = active and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(150, 155, 168)
        b.Font = Enum.Font.Gotham
        b.TextSize = 10
        b.Parent = modeRow
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
        local s = Instance.new("UIStroke", b)
        s.Color = active and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(28, 30, 40)
        s.Thickness = 1
        return b, s
    end

    local shufBtn, shufStroke = makeModeBtn(0, 0.25, "shuffle", MusicPlayer.Shuffle)
    local repBtn, repStroke = makeModeBtn(0.25, 0.25, "repeat all", MusicPlayer.RepeatAll)
    local bassBtn, bassStroke = makeModeBtn(0.5, 0.25, "bass boost", MusicPlayer.BassBoost)
    local normBtn, normStroke = makeModeBtn(0.75, 0.25, "normal", MusicPlayer.NormalMode)

    shufBtn.MouseButton1Click:Connect(function()
        MusicPlayer.Shuffle = not MusicPlayer.Shuffle
        shufBtn.TextColor3 = MusicPlayer.Shuffle and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(150, 155, 168)
        shufStroke.Color = MusicPlayer.Shuffle and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(28, 30, 40)
    end)

    repBtn.MouseButton1Click:Connect(function()
        MusicPlayer.RepeatAll = not MusicPlayer.RepeatAll
        repBtn.TextColor3 = MusicPlayer.RepeatAll and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(150, 155, 168)
        repStroke.Color = MusicPlayer.RepeatAll and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(28, 30, 40)
    end)

    bassBtn.MouseButton1Click:Connect(function()
        MusicPlayer.BassBoost = not MusicPlayer.BassBoost
        eq.Enabled = MusicPlayer.BassBoost
        eq.LowGain = MusicPlayer.BassBoost and 10 or 0
        bassBtn.TextColor3 = MusicPlayer.BassBoost and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(150, 155, 168)
        bassStroke.Color = MusicPlayer.BassBoost and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(28, 30, 40)
    end)

    normBtn.MouseButton1Click:Connect(function()
        MusicPlayer.NormalMode = not MusicPlayer.NormalMode
        normBtn.TextColor3 = MusicPlayer.NormalMode and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(150, 155, 168)
        normStroke.Color = MusicPlayer.NormalMode and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(28, 30, 40)
    end)

    local searchRow = Instance.new("Frame")
    searchRow.Size = UDim2.new(1, -20, 0, 24)
    searchRow.Position = UDim2.fromOffset(10, 190)
    searchRow.BackgroundTransparency = 1
    searchRow.Parent = contentFrame

    local searchBox = Instance.new("TextBox")
    searchBox.Size = UDim2.new(1, -64, 1, 0)
    searchBox.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
    searchBox.PlaceholderText = "search songs or Enter Audio ID..."
    searchBox.PlaceholderColor3 = Color3.fromRGB(90, 95, 108)
    searchBox.Text = ""
    searchBox.TextColor3 = Color3.fromRGB(220, 225, 238)
    searchBox.Font = Enum.Font.Gotham
    searchBox.TextSize = 10
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.ClearTextOnFocus = false
    searchBox.Parent = searchRow
    Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 4)
    local sbStroke = Instance.new("UIStroke", searchBox)
    sbStroke.Color = Color3.fromRGB(28, 30, 40)
    sbStroke.Thickness = 1
    local sPad = Instance.new("UIPadding", searchBox)
    sPad.PaddingLeft = UDim.new(0, 8)

    local randomBtn = Instance.new("TextButton")
    randomBtn.Size = UDim2.fromOffset(58, 24)
    randomBtn.Position = UDim2.new(1, -58, 0, 0)
    randomBtn.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
    randomBtn.Text = "random"
    randomBtn.TextColor3 = Color3.fromRGB(170, 175, 188)
    randomBtn.Font = Enum.Font.Gotham
    randomBtn.TextSize = 10
    randomBtn.Parent = searchRow
    Instance.new("UICorner", randomBtn).CornerRadius = UDim.new(0, 4)
    local rbStroke = Instance.new("UIStroke", randomBtn)
    rbStroke.Color = Color3.fromRGB(28, 30, 40)
    rbStroke.Thickness = 1

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -20, 0, 138)
    scroll.Position = UDim2.fromOffset(10, 220)
    scroll.BackgroundColor3 = Color3.fromRGB(14, 15, 20)
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 2
    scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 162, 255)
    scroll.CanvasSize = UDim2.fromOffset(0, #MusicPlayer.Playlist * 24 + 4)
    scroll.Parent = contentFrame
    Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 2)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = scroll

    local songRows = {}
    local function playTrack(idx)
        if idx < 1 then idx = #MusicPlayer.Playlist end
        if idx > #MusicPlayer.Playlist then idx = 1 end
        MusicPlayer.CurrentTrack = idx
        local item = MusicPlayer.Playlist[idx]
        sound.SoundId = item.id
        sound.TimePosition = 0
        sound:Play()
        MusicPlayer.Playing = true
        playBtn.Text = "||"
        trackTitle.Text = item.title
        trackStatus.Text = "playing"
        trackSub.Text = "track " .. idx .. " of " .. #MusicPlayer.Playlist .. " · Community"
        totTimeLbl.Text = item.time

        for i, r in ipairs(songRows) do
            local isCur = (i == idx)
            r.Button.BackgroundColor3 = isCur and Color3.fromRGB(21, 34, 50) or Color3.fromRGB(16, 17, 23)
            r.Title.TextColor3 = isCur and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(190, 195, 205)
            r.Title.Text = (isCur and "... " or "") .. item.title
            r.Time.TextColor3 = isCur and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(110, 115, 125)
        end
    end

    playBtn.MouseButton1Click:Connect(function()
        if MusicPlayer.Playing then
            sound:Pause()
            MusicPlayer.Playing = false
            playBtn.Text = ">"
            trackStatus.Text = "ready"
        else
            if sound.SoundId == "" then
                playTrack(MusicPlayer.CurrentTrack)
            else
                sound:Resume()
                MusicPlayer.Playing = true
                playBtn.Text = "||"
                trackStatus.Text = "playing"
            end
        end
    end)

    prevBtn.MouseButton1Click:Connect(function()
        playTrack(MusicPlayer.CurrentTrack - 1)
    end)

    nextBtn.MouseButton1Click:Connect(function()
        if MusicPlayer.Shuffle then
            playTrack(math.random(1, #MusicPlayer.Playlist))
        else
            playTrack(MusicPlayer.CurrentTrack + 1)
        end
    end)

    randomBtn.MouseButton1Click:Connect(function()
        playTrack(math.random(1, #MusicPlayer.Playlist))
    end)

    searchBox.FocusLost:Connect(function(enterPressed)
        local query = searchBox.Text:gsub("%s+", "")
        if #query > 0 then
            local cleanNum = query:gsub("%D+", "")
            if #cleanNum > 4 then
                sound.SoundId = "rbxassetid://" .. cleanNum
                sound.TimePosition = 0
                sound:Play()
                MusicPlayer.Playing = true
                playBtn.Text = "||"
                trackTitle.Text = "Custom: " .. query
                trackStatus.Text = "playing"
                trackSub.Text = "Custom Audio Stream"
                return
            end
        end
    end)

    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(searchBox.Text)
        for i, r in ipairs(songRows) do
            local m = string.lower(MusicPlayer.Playlist[i].title)
            r.Button.Visible = (q == "" or m:find(q, 1, true) ~= nil)
        end
    end)

    for i, trk in ipairs(MusicPlayer.Playlist) do
        local isCur = (i == 1)
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -4, 0, 22)
        row.BackgroundColor3 = isCur and Color3.fromRGB(21, 34, 50) or Color3.fromRGB(16, 17, 23)
        row.Text = ""
        row.AutoButtonColor = true
        row.LayoutOrder = i
        row.Parent = scroll
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)

        local tLbl = Instance.new("TextLabel")
        tLbl.Size = UDim2.new(1, -45, 1, 0)
        tLbl.Position = UDim2.fromOffset(6, 0)
        tLbl.BackgroundTransparency = 1
        tLbl.Text = (isCur and "... " or "") .. trk.title
        tLbl.TextColor3 = isCur and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(190, 195, 205)
        tLbl.Font = Enum.Font.Gotham
        tLbl.TextSize = 10
        tLbl.TextXAlignment = Enum.TextXAlignment.Left
        tLbl.TextTruncate = Enum.TextTruncate.AtEnd
        tLbl.Parent = row

        local dLbl = Instance.new("TextLabel")
        dLbl.Size = UDim2.fromOffset(40, 22)
        dLbl.Position = UDim2.new(1, -44, 0, 0)
        dLbl.BackgroundTransparency = 1
        dLbl.Text = trk.time
        dLbl.TextColor3 = isCur and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(110, 115, 125)
        dLbl.Font = Enum.Font.Gotham
        dLbl.TextSize = 9
        dLbl.TextXAlignment = Enum.TextXAlignment.Right
        dLbl.Parent = row

        row.MouseButton1Click:Connect(function()
            playTrack(i)
        end)

        songRows[i] = { Button = row, Title = tLbl, Time = dLbl }
    end

    local loadCommBtn = Instance.new("TextButton")
    loadCommBtn.Size = UDim2.new(1, -20, 0, 24)
    loadCommBtn.Position = UDim2.fromOffset(10, 364)
    loadCommBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
    loadCommBtn.Text = "Load Community Songs"
    loadCommBtn.TextColor3 = Color3.fromRGB(210, 215, 228)
    loadCommBtn.Font = Enum.Font.GothamBold
    loadCommBtn.TextSize = 10
    loadCommBtn.Parent = contentFrame
    Instance.new("UICorner", loadCommBtn).CornerRadius = UDim.new(0, 4)
    local lcbStroke = Instance.new("UIStroke", loadCommBtn)
    lcbStroke.Color = Color3.fromRGB(30, 32, 42)
    lcbStroke.Thickness = 1

    loadCommBtn.MouseButton1Click:Connect(function()
        if Library and Library.notifications then
            Library.notifications:create_notification({
                name = "Music Player",
                info = "Refreshed 50 songs from community library!",
                lifetime = 2
            })
        end
    end)

    local footNote1 = Instance.new("TextLabel")
    footNote1.Size = UDim2.new(1, -20, 0, 12)
    footNote1.Position = UDim2.fromOffset(10, 394)
    footNote1.BackgroundTransparency = 1
    footNote1.Text = "load songs by dragging .mp3 files into the Songs folder"
    footNote1.TextColor3 = Color3.fromRGB(100, 105, 118)
    footNote1.Font = Enum.Font.Gotham
    footNote1.TextSize = 8
    footNote1.Parent = contentFrame

    local footNote2 = Instance.new("TextLabel")
    footNote2.Size = UDim2.new(1, -20, 0, 12)
    footNote2.Position = UDim2.fromOffset(10, 407)
    footNote2.BackgroundTransparency = 1
    footNote2.Text = "workspace / Sleepy Hub / Songs"
    footNote2.TextColor3 = Color3.fromRGB(80, 85, 98)
    footNote2.Font = Enum.Font.Gotham
    footNote2.TextSize = 8
    footNote2.Parent = contentFrame

    sound.Ended:Connect(function()
        if MusicPlayer.RepeatAll then
            if MusicPlayer.Shuffle then
                playTrack(math.random(1, #MusicPlayer.Playlist))
            else
                playTrack(MusicPlayer.CurrentTrack + 1)
            end
        else
            MusicPlayer.Playing = false
            playBtn.Text = ">"
            trackStatus.Text = "ready"
        end
    end)

    RunService.Heartbeat:Connect(function()
        if MusicPlayer.Playing and sound.TimeLength > 0 then
            local pos = sound.TimePosition
            local len = sound.TimeLength
            local mins = math.floor(pos / 60)
            local secs = math.floor(pos % 60)
            curTimeLbl.Text = string.format("%d:%02d", mins, secs)
            if not progDragging then
                progFill.Size = UDim2.new(math.clamp(pos / len, 0, 1), 0, 1, 0)
            end
        end
    end)
end

local function initKeybindsWidget()
    local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
    local sg = Instance.new("ScreenGui")
    sg.Name = "_MeowKeybindsWidget"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() sg.Parent = coreGui end)
    if not sg.Parent then
        pcall(function() sg.Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 0.5) end)
    end

    local main = Instance.new("Frame")
    main.Name = "KeybindsFrame"
    main.Size = UDim2.fromOffset(180, 60)
    main.Position = UDim2.new(1, -300, 1, -120)
    main.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
    main.BorderSizePixel = 0
    main.Parent = sg
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 4)
    local stroke = Instance.new("UIStroke", main)
    stroke.Color = Color3.fromRGB(28, 30, 38)
    stroke.Thickness = 1

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 22)
    title.BackgroundTransparency = 1
    title.Text = "keybinds"
    title.TextColor3 = Color3.fromRGB(240, 245, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 10
    title.Parent = main

    local bindLine = Instance.new("TextLabel")
    bindLine.Size = UDim2.new(1, -12, 0, 20)
    bindLine.Position = UDim2.fromOffset(6, 26)
    bindLine.BackgroundTransparency = 1
    bindLine.RichText = true
    bindLine.Text = '<font color="#00A2FF">[A]</font> silent aim <font color="#888899">(Always)</font>'
    bindLine.TextColor3 = Color3.fromRGB(220, 225, 235)
    bindLine.Font = Enum.Font.Gotham
    bindLine.TextSize = 10
    bindLine.TextXAlignment = Enum.TextXAlignment.Center
    bindLine.Parent = main
end

local function runUnlockAllCosmetics()
    pcall(function()
        local rep = game:GetService("ReplicatedStorage")
        local ps = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 0.5)
        if not ps then return end
        local PlayerDataController = require(ps.Controllers.PlayerDataController)
        local CosmeticLibrary = require(rep.Modules.CosmeticLibrary)
        local ItemLibrary = require(rep.Modules.ItemLibrary)
        local currentData = PlayerDataController.CurrentData

        if currentData and currentData.CosmeticInventory and CosmeticLibrary and CosmeticLibrary.Cosmetics then
            for k in pairs(CosmeticLibrary.Cosmetics) do
                currentData.CosmeticInventory[k] = true
            end
            if currentData.WeaponInventory and ItemLibrary and ItemLibrary.Items then
                for k in pairs(ItemLibrary.Items) do
                    local found = false
                    for _, w in ipairs(currentData.WeaponInventory) do
                        if type(w) == "table" and w.Name == k then found = true break end
                    end
                    if not found then
                        table.insert(currentData.WeaponInventory, { Name = k, Prestige = 0, Level = 100, XP = 0 })
                    end
                end
            end
            if type(currentData.Replicate) == "function" then
                pcall(function() currentData:Replicate("CosmeticInventory") end)
                pcall(function() currentData:Replicate("WeaponInventory") end)
            end
        end

        local uiMod = ps:FindFirstChild("Modules") and ps.Modules:FindFirstChild("UserInterface")
        if uiMod and uiMod:FindFirstChild("Pages") then
            local Pages = require(uiMod.Pages)
            if Pages and Pages.PageSystem then
                pcall(function() Pages.PageSystem:OpenPage("Customize") end)
                pcall(function() Pages.PageSystem:OpenPage("Armory") end)
            end
        end
    end)
end

local CosmeticChangerWindow = nil

local CosmeticChangerWindow = nil
task.spawn(function()
local plrs = game:GetService("Players")
local reps = game:GetService("ReplicatedStorage")
local http = game:GetService("HttpService")
local collectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera

local lp = plrs.LocalPlayer
if not lp then return end

local lps = lp:FindFirstChild("PlayerScripts") or lp:WaitForChild("PlayerScripts", 2)
if not lps then return end

local ctrls = lps:FindFirstChild("Controllers") or lps:WaitForChild("Controllers", 2)
local rmods = reps:FindFirstChild("Modules") or reps:WaitForChild("Modules", 2)

local function makeDraggable(obj, handle)
    handle = handle or obj
    local dragging, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = obj.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local function safeRequireModule(module)
	if not module then return nil end
	local ok, result = pcall(function() return require(module) end)
	return ok and result or nil
end

-- Resilient background loader: polls up to 30 times (6s total) without blocking
local elib, clib, ilib, consts, dctrl
for _ = 1, 30 do
    pcall(function()
        if not rmods then rmods = reps:FindFirstChild("Modules") end
        if not ctrls and lps then ctrls = lps:FindFirstChild("Controllers") end
        if rmods then
            if not elib then elib = safeRequireModule(rmods:FindFirstChild("EnumLibrary")) end
            if not clib then clib = safeRequireModule(rmods:FindFirstChild("CosmeticLibrary")) end
            if not ilib then ilib = safeRequireModule(rmods:FindFirstChild("ItemLibrary")) end
            if not consts then consts = safeRequireModule(rmods:FindFirstChild("CONSTANTS")) end
        end
        if ctrls and not dctrl then
            dctrl = safeRequireModule(ctrls:FindFirstChild("PlayerDataController"))
        end
    end)
    if elib and clib and ilib and consts and dctrl and clib.Cosmetics then
        break
    end
    task.wait(0.2)
end

if elib and elib.WaitForEnumBuilder then
	pcall(function() elib:WaitForEnumBuilder() end)
end

if not (elib and clib and ilib and consts and dctrl and clib.Cosmetics) then
    warn("[Sleepy Hub] Game modules still replicating, cosmetic changer will retry in background")
    return
end
local coss = clib.Cosmetics

local function findDescendantByName(parent, name)
	if not parent then return nil end
	local direct = parent:FindFirstChild(name)
	if direct then return direct end
	for _, descendant in ipairs(parent:GetDescendants()) do
		if descendant.Name == name then
			return descendant
		end
	end
	return nil
end

KNIFE_CUSTOM_SKIN = "Knife (Custom Skin)"
REAVER_KNIFE_CUSTOM_SKIN = "reaver"
DAGGERS_CUSTOM_SKIN = "Jett"
SATCHEL_CUSTOM_SKIN = "Raze"
SNIPER_CUSTOM_SKIN = "Chamber"
RPG_CUSTOM_SKIN = "RPG Raze"
FISTS_CUSTOM_SKIN = "Agent"
BOW_CUSTOM_SKIN = "Sova"
ASSAULT_RIFLE_CUSTOM_SKIN = "Vandal"
DICE_TRIPMINE_SKIN = "Subspace Tripmine (Custom Skin)"
DICE_TRIPMINE_OUTER_MESH_ID = "rbxassetid://5555691474"
DICE_TRIPMINE_INNER_MESH_ID = "rbxassetid://5555691356"
DICE_TRIPMINE_IMAGE_ID = "rbxassetid://98372867049331"
DICE_TRIPMINE_IMAGE_HIGH_RES_ID = "rbxassetid://75601061529918"
DICE_TRIPMINE_MESH_SCALE = 3.35
DICE_TRIPMINE_WORLD_MESH_SCALE = 3.25
SPIKE_TRIPMINE_SKIN = "Spike"
SPIKE_TRIPMINE_MESH_ID = "rbxassetid://97754746098028"
TRIPMINE_STAR_REMOVE_MESH_ID = "rbxassetid://13792525075"
SPIKE_TRIPMINE_MESH_SCALE = 85
SPIKE_TRIPMINE_WORLD_MESH_SCALE = 50
SNIPER_CUSTOM_REPLACEMENT_MESH_ID = "rbxassetid://98786413608787"
SNIPER_CUSTOM_REPLACEMENT_TEXTURE_ID = "rbxassetid://131686603013672"
SNIPER_CUSTOM_REPLACEMENT_SIZE = Vector3.new(0.025, 0.025, 0.025)
SNIPER_CUSTOM_REPLACEMENT_OFFSET = Vector3.new(0, -0.25, 0)
DAGGERS_CUSTOM_SOURCE_MESH_ID = "rbxassetid://94772705561955"
DAGGERS_CUSTOM_REPLACEMENT_MESH_ID = "rbxassetid://128075492497238"
DAGGERS_CUSTOM_REPLACEMENT_TEXTURE_ID = "rbxassetid://79246900644201"
DAGGERS_CUSTOM_REPLACEMENT_SIZE = Vector3.new(0.03, 0.03, 0.03)
DAGGERS_CUSTOM_REPLACEMENT_ROTATION = Vector3.new(0, 90, -90)
SATCHEL_CUSTOM_REPLACEMENT_MESH_ID = "rbxassetid://129982008330139"
SATCHEL_CUSTOM_REPLACEMENT_TEXTURE_ID = "rbxassetid://121713947189258"
SATCHEL_CUSTOM_REPLACEMENT_SIZE = Vector3.new(0.5, 0.5, 0.5)
SATCHEL_CUSTOM_WORLD_REPLACEMENT_SIZE = Vector3.new(0.6, 0.6, 0.6)
SATCHEL_CUSTOM_REPLACEMENT_ROTATION = Vector3.new(0, -90, 0)
RPG_CUSTOM_BODY_REPLACEMENT_MESH_ID = "rbxassetid://81554047161707"
RPG_CUSTOM_BODY_REPLACEMENT_TEXTURE_ID = "rbxassetid://133257377819985"
RPG_CUSTOM_REPLACEMENT_SCALE = 0.5
RPG_CUSTOM_REPLACEMENT_ROTATION = Vector3.new(0, 90, 0)
RPG_CUSTOM_REPLACEMENT_OFFSET = Vector3.new(0.04, 0, 0)
FISTS_CUSTOM_LEFT_MESH_ID = "rbxassetid://120273083766829"
FISTS_CUSTOM_LEFT_TEXTURE_ID = "rbxassetid://124608382264962"
FISTS_CUSTOM_RIGHT_MESH_ID = "rbxassetid://129220833982000"
FISTS_CUSTOM_RIGHT_TEXTURE_ID = "rbxassetid://118482605175566"
FISTS_CUSTOM_MESH_SCALE = Vector3.new(0.1, 0.1, 0.1)
FISTS_CUSTOM_LEFT_ROTATION = Vector3.new(45, 0, 0)
FISTS_CUSTOM_RIGHT_ROTATION = Vector3.new(-45, 0, 0)
BOW_CUSTOM_BODY_REPLACEMENT_MESH_ID = "rbxassetid://80147707463344"
BOW_CUSTOM_BODY_REPLACEMENT_TEXTURE_ID = "rbxassetid://87690225474067"
BOW_CUSTOM_ARROW_REPLACEMENT_MESH_ID = "rbxassetid://97839236861642"
BOW_CUSTOM_ARROW_REPLACEMENT_TEXTURE_ID = "rbxassetid://82458179247269"
BOW_CUSTOM_REPLACEMENT_SIZE = Vector3.new(0.25, 0.25, 0.25)

CUSTOM_SKIN_IMAGE_OVERRIDES = {
	[REAVER_KNIFE_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	["sky"] = { Image = "", ImageHighResolution = "" },
	["Camera"] = { Image = "", ImageHighResolution = "" },
	["Grenade Raze"] = { Image = "", ImageHighResolution = "" },
	[DAGGERS_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	[SATCHEL_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	[SNIPER_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	["Operator"] = { Image = "", ImageHighResolution = "" },
	[RPG_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	[FISTS_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	[BOW_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	[ASSAULT_RIFLE_CUSTOM_SKIN] = { Image = "", ImageHighResolution = "" },
	[DICE_TRIPMINE_SKIN] = { Image = DICE_TRIPMINE_IMAGE_ID, ImageHighResolution = DICE_TRIPMINE_IMAGE_HIGH_RES_ID },
	[SPIKE_TRIPMINE_SKIN] = { Image = "", ImageHighResolution = "" }
}

SNIPER_MESH_SKIN_OVERRIDES = {
	[SNIPER_CUSTOM_SKIN] = {
		Skin = SNIPER_CUSTOM_SKIN,
		BodyMeshIds = {
			"rbxassetid://95497877882755",
			"rbxassetid://118920880889483",
			"rbxassetid://80662423119419"
		},
		RemoveMeshIds = {
			"rbxassetid://100168191352015",
			"rbxassetid://82935541182957",
			"rbxassetid://95388370230390",
			"rbxassetid://84918196407550"
		},
		ReplacementMeshId = SNIPER_CUSTOM_REPLACEMENT_MESH_ID,
		ReplacementTextureId = SNIPER_CUSTOM_REPLACEMENT_TEXTURE_ID,
		ReplacementSize = SNIPER_CUSTOM_REPLACEMENT_SIZE,
		ReplacementOffset = SNIPER_CUSTOM_REPLACEMENT_OFFSET
	},
	["Operator"] = {
		Skin = "Operator",
		BodyMeshIds = {
			"rbxassetid://13188893115",
			"rbxassetid://13188892761",
			"rbxassetid://14778413014",
			"rbxassetid://13188893017",
			"rbxassetid://14774727092"
		},
		RemoveMeshIds = {
			"rbxassetid://13188893310",
			"rbxassetid://13188892855"
		},
		BulletMeshIds = {
			"rbxassetid://14002915797"
		},
		MagazineMeshIds = {
			"rbxassetid://13188892532",
			"rbxassetid://13188892651"
		},
		BodyReplacementMeshId = "rbxassetid://132995629661821",
		BodyReplacementTextureId = "rbxassetid://80634410259243",
		ScopeReplacementMeshId = "rbxassetid://103988563532751",
		ScopeReplacementTextureId = "rbxassetid://136789986141252",
		MagazineReplacementMeshId = "rbxassetid://80074307887476",
		MagazineReplacementTextureId = "rbxassetid://80634410259243",
		ReplacementSize = Vector3.new(0.3, 0.3, 0.3),
		ReplacementOffset = Vector3.new(0, -0.25, 0),
		ScopeOffset = Vector3.new(0.175, 0.5, 0.005),
		MagazineOffset = Vector3.new(0.7, 0, 0.05),
		BulletOffset = Vector3.new(-1.25, 0, 0),
		ReplacementVersion = 9
	}
}

DAGGERS_MESH_SKIN_OVERRIDES = {
	[DAGGERS_CUSTOM_SKIN] = {
		Skin = DAGGERS_CUSTOM_SKIN,
		SourceMeshIds = { DAGGERS_CUSTOM_SOURCE_MESH_ID },
		ReplacementMeshId = DAGGERS_CUSTOM_REPLACEMENT_MESH_ID,
		ReplacementTextureId = DAGGERS_CUSTOM_REPLACEMENT_TEXTURE_ID,
		ReplacementSize = DAGGERS_CUSTOM_REPLACEMENT_SIZE,
		ReplacementRotation = DAGGERS_CUSTOM_REPLACEMENT_ROTATION,
		ReplacementVersion = 6,
		FallbackBodyNames = { "LeftBody", "RightBody" }
	}
}

SATCHEL_MESH_SKIN_OVERRIDES = {
	[SATCHEL_CUSTOM_SKIN] = {
		Skin = SATCHEL_CUSTOM_SKIN,
		SourceMeshIds = {
			"rbxassetid://138805549853994",
			"rbxassetid://125258747465100",
			"rbxassetid://111319295872696",
			"rbxassetid://129504437671598",
			"rbxassetid://104440368867933"
		},
		ReplacementMeshId = SATCHEL_CUSTOM_REPLACEMENT_MESH_ID,
		ReplacementTextureId = SATCHEL_CUSTOM_REPLACEMENT_TEXTURE_ID,
		ReplacementSize = SATCHEL_CUSTOM_REPLACEMENT_SIZE,
		WorldReplacementSize = SATCHEL_CUSTOM_WORLD_REPLACEMENT_SIZE,
		ReplacementRotation = SATCHEL_CUSTOM_REPLACEMENT_ROTATION,
		ReplacementVersion = 5
	},
	[REAVER_KNIFE_CUSTOM_SKIN] = {
		Skin = REAVER_KNIFE_CUSTOM_SKIN,
		SourceMeshIds = {
			"rbxassetid://85166039303292",
			"rbxassetid://125674590013235",
			"rbxassetid://97042702941502",
			"rbxassetid://116723276788898",
			"rbxassetid://99266754879173"
		},
		ReplacementMeshId = "rbxassetid://76054449109492",
		ReplacementTextureId = "rbxassetid://117578984602503",
		ReplacementSize = Vector3.new(0.3, 0.3, 0.3),
		ReplacementRotation = Vector3.new(0, 90, 0),
		ReplacementOffset = Vector3.new(0, 0.5, 0),
		ReplacementVersion = 3
	},
	["sky"] = {
		Skin = "sky",
		SourceMeshIds = { "rbxassetid://140203670599306" },
		ReplacementMeshId = "rbxassetid://78577370691269",
		ReplacementTextureId = "rbxassetid://130284287910497",
		ReplacementSize = Vector3.new(0.6, 0.6, 0.6),
		ReplacementRotation = Vector3.new(0, 90, 0),
		WorldSourceMeshIds = { "rbxassetid://140203670599306" },
		WorldReplacementMeshId = "rbxassetid://111122607123480",
		WorldReplacementTextureId = "rbxassetid://86629139856581",
		WorldReplacementSize = Vector3.new(0.3, 0.3, 0.3),
		WorldReplacementRotation = Vector3.zero,
		ReplacementVersion = 2
	},
	["Grenade Raze"] = {
		Skin = "Grenade Raze",
		SourceMeshIds = {
			"rbxassetid://87132852844264",
			"rbxassetid://96681677373844",
			"rbxassetid://121396126155803",
			"rbxassetid://121842208464560"
		},
		ReplacementMeshId = "rbxassetid://80612596590820",
		ReplacementTextureId = "rbxassetid://123233413518598",
		ReplacementSize = Vector3.new(0.8, 0.8, 0.8),
		ReplacementVersion = 2
	},
	["Camera"] = {
		Skin = "Camera",
		SourceMeshIds = {
			"rbxassetid://17835823024",
			"rbxassetid://17835823121",
			"rbxassetid://17835823211"
		},
		ReplacementMeshId = "rbxassetid://112849634500139",
		ReplacementTextureId = "rbxassetid://126465878813440",
		ReplacementSize = Vector3.new(0.5, 0.5, 0.5),
		ReplacementRotation = Vector3.new(0, 0, -90),
		WorldSourceMeshIds = {
			"rbxassetid://17835823024",
			"rbxassetid://17835823121",
			"rbxassetid://17835823211"
		},
		WorldReplacementSize = Vector3.new(2, 2, 2),
		WorldReplacementRotation = Vector3.new(0, 90, -90),
		ReplacementVersion = 2
	}
}

RPG_MESH_SKIN_OVERRIDES = {
	[RPG_CUSTOM_SKIN] = {
		Skin = RPG_CUSTOM_SKIN,
		BodyMeshIds = {
			"rbxassetid://17638908187",
			"rbxassetid://17638908626"
		},
		JuggleMeshIds = {
			"rbxassetid://17638908803",
			"rbxassetid://17638907818"
		},
		RocketMeshIds = {
			"rbxassetid://17638908803",
			"rbxassetid://17638907818"
		},
		BodyReplacementMeshId = RPG_CUSTOM_BODY_REPLACEMENT_MESH_ID,
		BodyReplacementTextureId = RPG_CUSTOM_BODY_REPLACEMENT_TEXTURE_ID,
		ReplacementScale = RPG_CUSTOM_REPLACEMENT_SCALE,
		ReplacementRotation = RPG_CUSTOM_REPLACEMENT_ROTATION,
		ReplacementOffset = RPG_CUSTOM_REPLACEMENT_OFFSET,
		ReplacementVersion = 3
	}
}

FISTS_MESH_SKIN_OVERRIDES = {
	[FISTS_CUSTOM_SKIN] = {
		Skin = FISTS_CUSTOM_SKIN,
		LeftPartName = "LeftItem",
		RightPartName = "RightItem",
		LeftMeshId = FISTS_CUSTOM_LEFT_MESH_ID,
		LeftTextureId = FISTS_CUSTOM_LEFT_TEXTURE_ID,
		RightMeshId = FISTS_CUSTOM_RIGHT_MESH_ID,
		RightTextureId = FISTS_CUSTOM_RIGHT_TEXTURE_ID,
		MeshScale = FISTS_CUSTOM_MESH_SCALE,
		LeftRotation = FISTS_CUSTOM_LEFT_ROTATION,
		RightRotation = FISTS_CUSTOM_RIGHT_ROTATION,
		ReplacementVersion = 1
	}
}

BOW_MESH_SKIN_OVERRIDES = {
	[BOW_CUSTOM_SKIN] = {
		Skin = BOW_CUSTOM_SKIN,
		BodyMeshIds = {
			"rbxassetid://116947825701555",
			"rbxassetid://80510746199823"
		},
		ArrowMeshIds = {
			"rbxassetid://108027163190911",
			"rbxassetid://114261802270550"
		},
		BodyReplacementMeshId = BOW_CUSTOM_BODY_REPLACEMENT_MESH_ID,
		BodyReplacementTextureId = BOW_CUSTOM_BODY_REPLACEMENT_TEXTURE_ID,
		ArrowReplacementMeshId = BOW_CUSTOM_ARROW_REPLACEMENT_MESH_ID,
		ArrowReplacementTextureId = BOW_CUSTOM_ARROW_REPLACEMENT_TEXTURE_ID,
		ReplacementSize = BOW_CUSTOM_REPLACEMENT_SIZE,
		ReplacementVersion = 2
	}
}

ASSAULT_RIFLE_MESH_SKIN_OVERRIDES = {
	[ASSAULT_RIFLE_CUSTOM_SKIN] = {
		Skin = ASSAULT_RIFLE_CUSTOM_SKIN,
		BodyMeshIds = {
			"rbxassetid://17661950733",
			"rbxassetid://17661950585",
			"rbxassetid://17662005180",
			"rbxassetid://17662016762"
		},
		BoltMeshIds = {
			"rbxassetid://17661950452"
		},
		MagazineMeshIds = {
			"rbxassetid://17662005301",
			"rbxassetid://17662005453"
		},
		ReloadMagazineMeshIds = {
			"rbxassetid://17662005453",
			"rbxassetid://17662005301"
		},
		BodyReplacementMeshId = "rbxassetid://138100951261312",
		BodyReplacementTextureId = "rbxassetid://84167100219585",
		MagazineReplacementMeshId = "rbxassetid://92935167277909",
		MagazineReplacementTextureId = "rbxassetid://84167100219585",
		ReloadMagazineReplacementMeshId = "rbxassetid://92935167277909",
		ReloadMagazineReplacementTextureId = "rbxassetid://84167100219585",
		ReplacementSize = Vector3.new(0.35, 0.35, 0.35),
		ReplacementOffset = Vector3.new(0.1, -0.25, 0.04),
		MagazineOffset = Vector3.new(-0.135, -0.2, -0.03),
		ReplacementVersion = 6
	}
}

TRIPMINE_MESH_SKIN_OVERRIDES = {
	[DICE_TRIPMINE_SKIN] = {
		Skin = DICE_TRIPMINE_SKIN,
		MeshIds = { DICE_TRIPMINE_OUTER_MESH_ID, DICE_TRIPMINE_INNER_MESH_ID },
		RemoveMeshId = TRIPMINE_STAR_REMOVE_MESH_ID,
		Scale = DICE_TRIPMINE_MESH_SCALE,
		WorldScale = DICE_TRIPMINE_WORLD_MESH_SCALE,
		WorldGroundOffset = 0.5,
		ExtraMeshScale = 1.15,
		WorldExtraMeshScale = 1,
		Color = Color3.fromRGB(255, 255, 255),
		Material = Enum.Material.SmoothPlastic,
		Reflectance = 0,
		ClearTexture = true
	},
	[SPIKE_TRIPMINE_SKIN] = {
		Skin = SPIKE_TRIPMINE_SKIN,
		MeshId = SPIKE_TRIPMINE_MESH_ID,
		RemoveMeshId = TRIPMINE_STAR_REMOVE_MESH_ID,
		Scale = SPIKE_TRIPMINE_MESH_SCALE,
		WorldScale = SPIKE_TRIPMINE_WORLD_MESH_SCALE,
		WorldGroundOffset = 0.5,
		Color = Color3.fromRGB(163, 162, 165),
		ClearTexture = true
	}
}

local function normalizeAssetId(assetId)
	return tostring(assetId or ""):match("%d+") or ""
end

local function getTripmineMeshIds(profile)
	local ids = {}
	if type(profile and profile.MeshIds) == "table" then
		for _, meshId in ipairs(profile.MeshIds) do
			if normalizeAssetId(meshId) ~= "" then
				table.insert(ids, meshId)
			end
		end
	elseif profile and normalizeAssetId(profile.MeshId) ~= "" then
		table.insert(ids, profile.MeshId)
	end
	return ids
end

local function getTripmineExtraMeshScale(profile, worldVisual)
	if worldVisual then
		return profile and profile.WorldExtraMeshScale or 1
	end
	return profile and profile.ExtraMeshScale or 1
end

local function getTripmineMeshSignature(profile, worldVisual)
	local normalized = {}
	for _, meshId in ipairs(getTripmineMeshIds(profile)) do
		table.insert(normalized, normalizeAssetId(meshId))
	end
	return table.concat(normalized, ",") .. "|" .. tostring(getTripmineExtraMeshScale(profile, worldVisual))
end

local function scaleTripmineMeshVector(scale, multiplier)
	multiplier = multiplier or 1
	if typeof(scale) == "Vector3" then
		return scale * multiplier
	end
	return Vector3.new(scale, scale, scale) * multiplier
end

local function meshMatchesAssetId(inst, assetId)
	local id = normalizeAssetId(assetId)
	if id == "" or typeof(inst) ~= "Instance" then return false end
	if inst:IsA("SpecialMesh") then
		return normalizeAssetId(inst.MeshId) == id or normalizeAssetId(inst.TextureId) == id
	elseif inst:IsA("MeshPart") then
		return normalizeAssetId(inst.MeshId) == id or normalizeAssetId(inst.TextureID) == id
	end
	return false
end

local function isCustomTripmineMeshIgnored(inst)
	local current = inst
	while current do
		if current:GetAttribute("__MeowHiddenTripmineMesh") then
			return true
		end
		local compactName = tostring(current.Name or ""):lower():gsub("[%s_%-%p]", "")
		if compactName:find("arm", 1, true)
			or compactName:find("hand", 1, true)
			or compactName:find("fake", 1, true)
			or compactName:find("charm", 1, true)
			or compactName:find("hitbox", 1, true) then
			return true
		end
		current = current.Parent
	end
	return false
end

local function scoreCustomTripmineMeshTarget(root, meshLike, removedMeshId)
	if removedMeshId and meshMatchesAssetId(meshLike, removedMeshId) then return nil end
	local part = meshLike:IsA("SpecialMesh") and meshLike.Parent or meshLike
	if not (part and part:IsA("BasePart")) or isCustomTripmineMeshIgnored(part) then return nil end
	local score = part.Size.Magnitude
	local name = tostring(part.Name or ""):lower()
	if root:IsA("Model") and part == root.PrimaryPart then score += 1000 end
	if name:find("mesh", 1, true) then score += 500 end
	if name:find("body", 1, true) then score += 250 end
	if name:find("mine", 1, true) or name:find("trip", 1, true) then score += 250 end
	return score
end

local function findCustomTripmineMeshTarget(root, profile)
	if typeof(root) ~= "Instance" then return nil end
	local best, bestScore = nil, -math.huge
	local removedMeshId = profile and (profile.RemoveMeshId or profile.HideMeshId)
	local function consider(obj)
		if obj:IsA("SpecialMesh") or obj:IsA("MeshPart") then
			local score = scoreCustomTripmineMeshTarget(root, obj, removedMeshId)
			if score and score > bestScore then
				best = obj
				bestScore = score
			end
		end
	end
	consider(root)
	for _, descendant in ipairs(root:GetDescendants()) do
		consider(descendant)
	end
	return best
end

local function removeTripmineMeshAsset(root, assetId)
	if typeof(root) ~= "Instance" or not assetId then return end
	local remove = {}
	local function queueIfMatch(obj)
		if meshMatchesAssetId(obj, assetId) then
			local part = obj:IsA("SpecialMesh") and obj.Parent or obj
			if part and part:IsA("BasePart") then
				table.insert(remove, part)
			elseif obj:IsA("SpecialMesh") then
				table.insert(remove, obj)
			end
		end
	end
	queueIfMatch(root)
	for _, obj in ipairs(root:GetDescendants()) do
		queueIfMatch(obj)
	end
	for _, obj in ipairs(remove) do
		if obj and obj.Parent then
			obj:SetAttribute("__MeowRemovedTripmineMesh", true)
			obj:Destroy()
		end
	end
end

local function removeCustomTripmineExtraMeshes(root)
	if typeof(root) ~= "Instance" then return end
	for _, obj in ipairs(root:GetDescendants()) do
		if obj:GetAttribute("__MeowCustomTripmineExtraMesh") then
			obj:Destroy()
		end
	end
end

local function getMeshLikePart(obj)
	if typeof(obj) ~= "Instance" then return nil end
	if obj:IsA("SpecialMesh") then
		return obj.Parent and obj.Parent:IsA("BasePart") and obj.Parent or nil
	end
	return obj:IsA("BasePart") and obj or nil
end

local function meshMatchesAnyAssetId(inst, assetIds)
	for _, assetId in ipairs(assetIds or {}) do
		if meshMatchesAssetId(inst, assetId) then
			return true
		end
	end
	return false
end

local function rotationCFrameFromDegrees(rotation)
	if typeof(rotation) ~= "Vector3" then return CFrame.identity end
	return CFrame.Angles(math.rad(rotation.X), math.rad(rotation.Y), math.rad(rotation.Z))
end

local function namePathContains(inst, needle)
	needle = tostring(needle or ""):lower()
	if needle == "" then return false end
	local current = inst
	while current and current ~= game do
		if tostring(current.Name or ""):lower():find(needle, 1, true) then
			return true
		end
		current = current.Parent
	end
	return false
end

local function hideDaggerMeshAnchor(part)
	if not (part and part:IsA("BasePart")) then return end
	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	pcall(function() part.CastShadow = false end)
	pcall(function() part.Size = Vector3.new(0.001, 0.001, 0.001) end)
	part:SetAttribute("__MeowDaggerHiddenAnchor", true)
	part:SetAttribute("IgnoreObject", true)
	part:SetAttribute("IgnoreTransparency", true)
	pcall(function() collectionService:RemoveTag(part, "Wrappable") end)
	if part:IsA("MeshPart") then
		pcall(function() part.TextureID = "" end)
	end
	for _, child in ipairs(part:GetDescendants()) do
		if child:IsA("Decal") or child:IsA("Texture") then
			child.Transparency = 1
		elseif child:IsA("SurfaceAppearance") then
			child:Destroy()
		elseif child:IsA("SpecialMesh") then
			child.Scale = Vector3.zero
			pcall(function() child.TextureId = "" end)
		end
	end
end

local function addReplacementSpecialMesh(part, profile, defaultScale)
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.FileMesh
	mesh.MeshId = profile.ReplacementMeshId
	pcall(function() mesh.TextureId = profile.ReplacementTextureId or "" end)
	mesh.Scale = profile.ReplacementMeshScale or profile.ReplacementSize or defaultScale or Vector3.new(1, 1, 1)
	pcall(function() mesh.VertexColor = Vector3.new(1, 1, 1) end)
	mesh.Parent = part
	return mesh
end

local function createDaggerReplacementMeshPart(anchor, profile)
	if not (anchor and anchor:IsA("BasePart")) then return false end
	if anchor:GetAttribute("__MeowDaggerReplacementMeshPart") then return true end

	local parent = anchor.Parent
	if not parent then return false end
	local originalName = anchor.Name
	anchor.Name = "__MeowDaggerAnchor_" .. originalName

	local replacement = Instance.new("Part")
	replacement.Name = originalName
	replacement.Size = Vector3.new(1, 1, 1)
	replacement.CFrame = anchor.CFrame * rotationCFrameFromDegrees(profile.ReplacementRotation)
	replacement.Anchored = anchor.Anchored
	replacement.CanCollide = false
	replacement.CanTouch = false
	replacement.CanQuery = false
	replacement.Massless = true
	replacement.Color = Color3.fromRGB(255, 255, 255)
	pcall(function() replacement.Material = anchor.Material end)
	pcall(function() replacement.CastShadow = false end)
	replacement:SetAttribute("__MeowCustomDaggerMesh", true)
	replacement:SetAttribute("__MeowDaggerReplacementMeshPart", true)
	replacement:SetAttribute("IgnoreTransparency", true)
	addReplacementSpecialMesh(replacement, profile)
	local wrapGroup = anchor:GetAttribute("WrapGroup")
	if wrapGroup ~= nil then
		replacement:SetAttribute("WrapGroup", wrapGroup)
	end
	pcall(function()
		if collectionService:HasTag(anchor, "Wrappable") then
			collectionService:AddTag(replacement, "Wrappable")
		end
	end)
	replacement.Parent = parent

	local weld = Instance.new("WeldConstraint")
	weld.Name = "__MeowDaggerReplacementWeld"
	weld.Part0 = anchor
	weld.Part1 = replacement
	weld.Parent = replacement

	hideDaggerMeshAnchor(anchor)
	return true
end

local function applyMeshReplacementToObject(obj, profile)
	if typeof(obj) ~= "Instance" then return false end
	if obj:GetAttribute("__MeowDaggerReplacementMeshPart") or obj:GetAttribute("__MeowDaggerHiddenAnchor") then
		return false
	end
	local part = getMeshLikePart(obj)
	if obj:IsA("MeshPart") then
		return createDaggerReplacementMeshPart(obj, profile)
	elseif obj:IsA("SpecialMesh") then
		if part then
			part.Transparency = 0
			part.LocalTransparencyModifier = 0
			part.Color = Color3.fromRGB(255, 255, 255)
			pcall(function() part.CastShadow = false end)
			if profile.ReplacementRotation then
				part.CFrame = part.CFrame * rotationCFrameFromDegrees(profile.ReplacementRotation)
			end
		end
		pcall(function() obj.MeshId = profile.ReplacementMeshId end)
		pcall(function() obj.TextureId = profile.ReplacementTextureId or "" end)
		if profile.ReplacementSize then
			pcall(function() obj.Scale = profile.ReplacementSize end)
		end
		obj:SetAttribute("__MeowCustomDaggerMesh", true)
		return true
	end
	return false
end

local function getDaggerMeshSignature(profile)
	local size = profile.ReplacementSize or Vector3.zero
	local rotation = profile.ReplacementRotation or Vector3.zero
	return table.concat({
		table.concat(profile.SourceMeshIds or {}, ","),
		tostring(profile.ReplacementMeshId or ""),
		tostring(profile.ReplacementTextureId or ""),
		tostring(size.X),
		tostring(size.Y),
		tostring(size.Z),
		tostring(rotation.X),
		tostring(rotation.Y),
		tostring(rotation.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

local function applyDaggerMeshProfile(root, profile)
	if typeof(root) ~= "Instance" or not profile then return false end
	local signature = getDaggerMeshSignature(profile)
	if root:GetAttribute("__MeowDaggerMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowDaggerMeshSignature") == signature then
		return true
	end

	local replaced, seen = 0, {}
	local function replaceIfTarget(obj)
		if seen[obj] or not meshMatchesAnyAssetId(obj, profile.SourceMeshIds) then return end
		seen[obj] = true
		if applyMeshReplacementToObject(obj, profile) then
			replaced += 1
		end
	end

	replaceIfTarget(root)
	for _, obj in ipairs(root:GetDescendants()) do
		replaceIfTarget(obj)
	end

	for _, bodyName in ipairs(profile.FallbackBodyNames or {}) do
		for _, obj in ipairs(root:GetDescendants()) do
			if obj.Name == bodyName then
				local target = obj:FindFirstChild("MeshPart")
				if target and not seen[target] and target:IsA("MeshPart") then
					seen[target] = true
					if applyMeshReplacementToObject(target, profile) then
						replaced += 1
					end
				end
			end
		end
	end

	root:SetAttribute("__MeowDaggerMeshSkin", profile.Skin)
	root:SetAttribute("__MeowDaggerMeshSignature", signature)
	root:SetAttribute("__MeowDaggerMeshCount", replaced)
	return replaced > 0
end

local function hideSatchelMeshAnchor(part)
	if not (part and part:IsA("BasePart")) then return end
	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	pcall(function() part.CastShadow = false end)
	pcall(function() part.Size = Vector3.new(0.001, 0.001, 0.001) end)
	part:SetAttribute("__MeowSatchelHiddenAnchor", true)
	part:SetAttribute("IgnoreObject", true)
	part:SetAttribute("IgnoreTransparency", true)
	pcall(function() collectionService:RemoveTag(part, "Wrappable") end)
	if part:IsA("MeshPart") then
		pcall(function() part.TextureID = "" end)
		pcall(function() part.MeshId = "" end)
	end
	for _, child in ipairs(part:GetDescendants()) do
		if child:IsA("Decal") or child:IsA("Texture") then
			child.Transparency = 1
		elseif child:IsA("SurfaceAppearance") then
			child:Destroy()
		elseif child:IsA("SpecialMesh") then
			child.Scale = Vector3.zero
			pcall(function() child.MeshId = "" end)
			pcall(function() child.TextureId = "" end)
		end
	end
end

local function getReplacementAverageCFrame(parts)
	local first = parts and parts[1]
	if not first then return CFrame.identity end
	local position = Vector3.zero
	for _, part in ipairs(parts) do
		position += part.Position
	end
	position /= #parts
	return CFrame.new(position) * (first.CFrame - first.CFrame.Position)
end

local function createSatchelReplacementMeshPart(root, profile, anchors)
	local anchor = anchors and anchors[1]
	if not (anchor and anchor:IsA("BasePart")) then return false end
	local parent = anchor.Parent
	if not parent then return false end

	for _, descendant in ipairs(root:GetDescendants()) do
		if descendant:GetAttribute("__MeowSatchelReplacementMeshPart") then
			descendant:Destroy()
		end
	end

	local replacement = Instance.new("Part")
	replacement.Name = "__MeowCustomSatchelReplacement"
	replacement.Size = Vector3.new(1, 1, 1)
	replacement.CFrame = getReplacementAverageCFrame(anchors)
		* CFrame.new(profile.ReplacementOffset or Vector3.zero)
		* rotationCFrameFromDegrees(profile.ReplacementRotation)
	replacement.Anchored = anchor.Anchored
	replacement.CanCollide = false
	replacement.CanTouch = false
	replacement.CanQuery = false
	replacement.Massless = true
	replacement.Color = Color3.fromRGB(255, 255, 255)
	pcall(function() replacement.Material = anchor.Material end)
	pcall(function() replacement.CastShadow = false end)
	replacement:SetAttribute("__MeowCustomSatchelMesh", true)
	replacement:SetAttribute("__MeowSatchelReplacementMeshPart", true)
	replacement:SetAttribute("IgnoreTransparency", true)
	addReplacementSpecialMesh(replacement, profile, Vector3.new(1, 1, 1))
	local wrapGroup = anchor:GetAttribute("WrapGroup")
	if wrapGroup ~= nil then
		replacement:SetAttribute("WrapGroup", wrapGroup)
	end
	pcall(function()
		if collectionService:HasTag(anchor, "Wrappable") then
			collectionService:AddTag(replacement, "Wrappable")
		end
	end)
	replacement.Parent = parent

	local weld = Instance.new("WeldConstraint")
	weld.Name = "__MeowSatchelReplacementWeld"
	weld.Part0 = anchor
	weld.Part1 = replacement
	weld.Parent = replacement

	for _, part in ipairs(anchors) do
		if part and part.Parent then
			if not part.Name:find("__MeowSatchelAnchor_", 1, true) then
				part.Name = "__MeowSatchelAnchor_" .. part.Name
			end
			hideSatchelMeshAnchor(part)
		end
	end
	return true
end

local function applySatchelReplacementToObject(obj, profile)
	if typeof(obj) ~= "Instance" then return false end
	if obj:GetAttribute("__MeowSatchelReplacementMeshPart") then return false end
	local part = getMeshLikePart(obj)
	if part and part:GetAttribute("__MeowSatchelHiddenAnchor") then return false end
	return part and createSatchelReplacementMeshPart(part.Parent or part, profile, { part }) or false
end

local function getSatchelMeshSignature(profile)
	local rotation = profile.ReplacementRotation or Vector3.zero
	local offset = profile.ReplacementOffset or Vector3.zero
	local size = profile.ReplacementSize or Vector3.zero
	return table.concat({
		table.concat(profile.SourceMeshIds or {}, ","),
		tostring(profile.ReplacementMeshId or ""),
		tostring(profile.ReplacementTextureId or ""),
		tostring(size.X),
		tostring(size.Y),
		tostring(size.Z),
		tostring(offset.X),
		tostring(offset.Y),
		tostring(offset.Z),
		tostring(rotation.X),
		tostring(rotation.Y),
		tostring(rotation.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

local function applySatchelMeshProfile(root, profile)
	if typeof(root) ~= "Instance" or not profile then return false end
	local signature = getSatchelMeshSignature(profile)
	if root:GetAttribute("__MeowSatchelMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowSatchelMeshSignature") == signature then
		return true
	end

	local bodyParts, seenObjects, seenParts = {}, {}, {}
	local function replaceIfTarget(obj)
		if seenObjects[obj] or not meshMatchesAnyAssetId(obj, profile.SourceMeshIds) then return end
		seenObjects[obj] = true
		local part = getMeshLikePart(obj)
		if part and not seenParts[part] then
			seenParts[part] = true
			table.insert(bodyParts, part)
		end
	end

	replaceIfTarget(root)
	for _, obj in ipairs(root:GetDescendants()) do
		replaceIfTarget(obj)
	end

	local replaced = createSatchelReplacementMeshPart(root, profile, bodyParts) and 1 or 0

	root:SetAttribute("__MeowSatchelMeshSkin", profile.Skin)
	root:SetAttribute("__MeowSatchelMeshSignature", signature)
	root:SetAttribute("__MeowSatchelMeshCount", replaced)
	return replaced > 0
end

local function getSatchelMeshProfileForAsset(cosmeticName, worldAsset)
	local profile = SATCHEL_MESH_SKIN_OVERRIDES[cosmeticName]
	if profile and worldAsset and (
		profile.WorldSourceMeshIds
		or profile.WorldReplacementMeshId
		or profile.WorldReplacementTextureId
		or profile.WorldReplacementSize
		or profile.WorldReplacementRotation
		or profile.WorldReplacementOffset
	) then
		local worldProfile = table.clone(profile)
		worldProfile.SourceMeshIds = profile.WorldSourceMeshIds or profile.SourceMeshIds
		worldProfile.ReplacementMeshId = profile.WorldReplacementMeshId or profile.ReplacementMeshId
		worldProfile.ReplacementTextureId = profile.WorldReplacementTextureId or profile.ReplacementTextureId
		worldProfile.ReplacementSize = profile.WorldReplacementSize or profile.ReplacementSize
		worldProfile.ReplacementRotation = profile.WorldReplacementRotation or profile.ReplacementRotation
		worldProfile.ReplacementOffset = profile.WorldReplacementOffset or profile.ReplacementOffset
		return worldProfile
	end
	return profile
end

local function hideRpgMeshPart(part)
	if not (part and part:IsA("BasePart")) then return false end
	if part:GetAttribute("__MeowRpgHiddenPart") then return true end
	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	pcall(function() part.CastShadow = false end)
	pcall(function() part.Size = Vector3.new(0.001, 0.001, 0.001) end)
	part:SetAttribute("__MeowRpgHiddenPart", true)
	part:SetAttribute("IgnoreObject", true)
	part:SetAttribute("IgnoreTransparency", true)
	part:SetAttribute("WrapGroup", 0)
	pcall(function() part:RemoveTag("Wrappable") end)
	pcall(function() collectionService:RemoveTag(part, "Wrappable") end)
	if part:IsA("MeshPart") then
		pcall(function() part.TextureID = "" end)
		pcall(function() part.MeshId = "" end)
	end
	for _, child in ipairs(part:GetDescendants()) do
		if child:IsA("Decal") or child:IsA("Texture") then
			child.Transparency = 1
		elseif child:IsA("SurfaceAppearance") then
			child:Destroy()
		elseif child:IsA("SpecialMesh") then
			child.Scale = Vector3.zero
			pcall(function() child.MeshId = "" end)
			pcall(function() child.TextureId = "" end)
		elseif child:IsA("Highlight") then
			child.Enabled = false
		end
	end
	return true
end

local function applyRpgMeshReplacement(obj, meshId, textureId, profile)
	local part = getMeshLikePart(obj)
	if not part or part:GetAttribute("__MeowRpgHiddenPart") then return false end
	part.Transparency = 0
	part.LocalTransparencyModifier = 0
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	part:SetAttribute("__MeowCustomRpgMesh", true)
	part:SetAttribute("IgnoreTransparency", true)
	if not part:GetAttribute("__MeowRpgReplacementAdjusted") then
		local scale = tonumber(profile and profile.ReplacementScale) or 1
		if scale ~= 1 then
			pcall(function()
				part.Size = part.Size * scale
			end)
		end
		if profile and profile.ReplacementOffset then
			pcall(function()
				part.CFrame = part.CFrame * CFrame.new(profile.ReplacementOffset)
			end)
		end
		if profile and profile.ReplacementRotation then
			pcall(function()
				part.CFrame = part.CFrame * rotationCFrameFromDegrees(profile.ReplacementRotation)
			end)
		end
		part:SetAttribute("__MeowRpgReplacementAdjusted", true)
	end
	if obj:IsA("MeshPart") then
		pcall(function() obj.MeshId = meshId end)
		pcall(function() obj.TextureID = textureId or "" end)
		return true
	elseif obj:IsA("SpecialMesh") then
		pcall(function() obj.MeshType = Enum.MeshType.FileMesh end)
		pcall(function() obj.MeshId = meshId end)
		pcall(function() obj.TextureId = textureId or "" end)
		pcall(function() obj.VertexColor = Vector3.new(1, 1, 1) end)
		return true
	end
	return false
end

local function getRpgMeshSignature(profile)
	local rotation = profile.ReplacementRotation or Vector3.zero
	local offset = profile.ReplacementOffset or Vector3.zero
	return table.concat({
		table.concat(profile.BodyMeshIds or {}, ","),
		table.concat(profile.JuggleMeshIds or {}, ","),
		table.concat(profile.RocketMeshIds or {}, ","),
		tostring(profile.BodyReplacementMeshId or ""),
		tostring(profile.BodyReplacementTextureId or ""),
		tostring(profile.ReplacementScale or 1),
		tostring(rotation.X),
		tostring(rotation.Y),
		tostring(rotation.Z),
		tostring(offset.X),
		tostring(offset.Y),
		tostring(offset.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

local function applyRpgMeshProfile(root, profile, options)
	if typeof(root) ~= "Instance" or not profile then return false end
	options = options or {}
	local signature = getRpgMeshSignature(profile)
	if root:GetAttribute("__MeowRpgMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowRpgMeshSignature") == signature
		and root:GetAttribute("__MeowRpgRocketVisible") == false then
		return true
	end

	local changed, removed, seen = 0, 0, {}
	local function applyIfTarget(obj)
		if seen[obj] then return end
		if not (meshMatchesAnyAssetId(obj, profile.BodyMeshIds)
			or meshMatchesAnyAssetId(obj, profile.JuggleMeshIds)
			or meshMatchesAnyAssetId(obj, profile.RocketMeshIds)) then
			return
		end
		seen[obj] = true
		local part = getMeshLikePart(obj)
		if not part then return end
		if (namePathContains(obj, "rocket") and meshMatchesAnyAssetId(obj, profile.RocketMeshIds))
			or (namePathContains(obj, "juggle") and meshMatchesAnyAssetId(obj, profile.JuggleMeshIds)) then
			if hideRpgMeshPart(part) then removed += 1 end
		elseif meshMatchesAnyAssetId(obj, profile.BodyMeshIds) then
			if applyRpgMeshReplacement(obj, profile.BodyReplacementMeshId, profile.BodyReplacementTextureId, profile) then
				changed += 1
			end
		end
	end

	applyIfTarget(root)
	for _, obj in ipairs(root:GetDescendants()) do
		applyIfTarget(obj)
	end

	root:SetAttribute("__MeowRpgMeshSkin", profile.Skin)
	root:SetAttribute("__MeowRpgMeshSignature", signature)
	root:SetAttribute("__MeowRpgRocketVisible", false)
	root:SetAttribute("__MeowRpgMeshCount", changed)
	root:SetAttribute("__MeowRpgHiddenCount", removed)
	return changed > 0 or removed > 0
end

local function createFistsReplacementPart(part, meshId, textureId, meshScale, rotation)
	if not (part and part:IsA("BasePart")) then return false end
	for _, child in ipairs(part:GetChildren()) do
		child:Destroy()
	end

	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	part:SetAttribute("__MeowFistsHiddenAnchor", true)
	part:SetAttribute("IgnoreTransparency", true)

	local replacement = Instance.new("Part")
	replacement.Name = "__MeowCustomFistsMesh"
	replacement.Size = part.Size
	replacement.CFrame = part.CFrame * rotationCFrameFromDegrees(rotation)
	replacement.Anchored = false
	replacement.CanCollide = false
	replacement.CanTouch = false
	replacement.CanQuery = false
	replacement.Massless = true
	replacement.Transparency = 0
	replacement.LocalTransparencyModifier = 0
	replacement:SetAttribute("__MeowCustomFistsMesh", true)
	replacement:SetAttribute("IgnoreTransparency", true)
	replacement.Parent = part

	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.FileMesh
	mesh.MeshId = meshId
	pcall(function() mesh.TextureId = textureId or "" end)
	mesh.Scale = meshScale or Vector3.new(0.1, 0.1, 0.1)
	pcall(function() mesh.VertexColor = Vector3.new(1, 1, 1) end)
	mesh.Parent = replacement

	local weld = Instance.new("WeldConstraint")
	weld.Name = "__MeowCustomFistsMeshWeld"
	weld.Part0 = part
	weld.Part1 = replacement
	weld.Parent = replacement
	return true
end

local function getFistsMeshSignature(profile)
	local scale = profile.MeshScale or Vector3.zero
	local leftRotation = profile.LeftRotation or Vector3.zero
	local rightRotation = profile.RightRotation or Vector3.zero
	return table.concat({
		tostring(profile.LeftMeshId or ""),
		tostring(profile.LeftTextureId or ""),
		tostring(profile.RightMeshId or ""),
		tostring(profile.RightTextureId or ""),
		tostring(scale.X),
		tostring(scale.Y),
		tostring(scale.Z),
		tostring(leftRotation.X),
		tostring(leftRotation.Y),
		tostring(leftRotation.Z),
		tostring(rightRotation.X),
		tostring(rightRotation.Y),
		tostring(rightRotation.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

local function applyFistsMeshProfile(root, profile)
	if typeof(root) ~= "Instance" or not profile then return false end
	local signature = getFistsMeshSignature(profile)
	if root:GetAttribute("__MeowFistsMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowFistsMeshSignature") == signature
		and (root:GetAttribute("__MeowFistsMeshCount") or 0) > 0 then
		return true
	end

	local left = findDescendantByName(root, profile.LeftPartName or "LeftItem")
	local right = findDescendantByName(root, profile.RightPartName or "RightItem")
	local applied = 0
	if createFistsReplacementPart(left, profile.LeftMeshId, profile.LeftTextureId, profile.MeshScale, profile.LeftRotation) then
		applied += 1
	end
	if createFistsReplacementPart(right, profile.RightMeshId, profile.RightTextureId, profile.MeshScale, profile.RightRotation) then
		applied += 1
	end

	root:SetAttribute("__MeowFistsMeshSkin", profile.Skin)
	root:SetAttribute("__MeowFistsMeshSignature", signature)
	root:SetAttribute("__MeowFistsMeshCount", applied)
	return applied > 0
end

local function hideBowMeshAnchor(part)
	if not (part and part:IsA("BasePart")) then return false end
	if part:GetAttribute("__MeowBowHiddenAnchor") then return true end
	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	pcall(function() part.CastShadow = false end)
	pcall(function() part.Size = Vector3.new(0.001, 0.001, 0.001) end)
	part:SetAttribute("__MeowBowHiddenAnchor", true)
	part:SetAttribute("IgnoreObject", true)
	part:SetAttribute("IgnoreTransparency", true)
	pcall(function() part:RemoveTag("Wrappable") end)
	pcall(function() collectionService:RemoveTag(part, "Wrappable") end)
	if part:IsA("MeshPart") then
		pcall(function() part.TextureID = "" end)
		pcall(function() part.MeshId = "" end)
	end
	for _, child in ipairs(part:GetDescendants()) do
		if child:IsA("Decal") or child:IsA("Texture") then
			child.Transparency = 1
		elseif child:IsA("SurfaceAppearance") then
			child:Destroy()
		elseif child:IsA("SpecialMesh") then
			child.Scale = Vector3.zero
			pcall(function() child.MeshId = "" end)
			pcall(function() child.TextureId = "" end)
		elseif child:IsA("Highlight") then
			child.Enabled = false
		end
	end
	return true
end

local function createBowReplacementMeshPart(root, anchors, replacementName, meshId, textureId, profile)
	local anchor = anchors and anchors[1]
	if not (anchor and anchor:IsA("BasePart")) then return false end
	local parent = anchor.Parent or root
	if not parent then return false end

	for _, descendant in ipairs(root:GetDescendants()) do
		if descendant:GetAttribute("__MeowBowReplacementMeshPart") and descendant.Name == replacementName then
			descendant:Destroy()
		end
	end

	local replacement = Instance.new("Part")
	replacement.Name = replacementName
	replacement.Size = Vector3.new(1, 1, 1)
	replacement.CFrame = getReplacementAverageCFrame(anchors)
	replacement.Anchored = anchor.Anchored
	replacement.CanCollide = false
	replacement.CanTouch = false
	replacement.CanQuery = false
	replacement.Massless = true
	replacement.Transparency = 0
	replacement.LocalTransparencyModifier = 0
	replacement:SetAttribute("__MeowCustomBowMesh", true)
	replacement:SetAttribute("__MeowBowReplacementMeshPart", true)
	replacement:SetAttribute("IgnoreTransparency", true)

	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.FileMesh
	mesh.MeshId = meshId
	pcall(function() mesh.TextureId = textureId or "" end)
	mesh.Scale = profile.ReplacementSize or Vector3.new(0.5, 0.5, 0.5)
	pcall(function() mesh.VertexColor = Vector3.new(1, 1, 1) end)
	mesh.Parent = replacement

	local wrapGroup = anchor:GetAttribute("WrapGroup")
	if wrapGroup ~= nil then
		replacement:SetAttribute("WrapGroup", wrapGroup)
	end
	pcall(function()
		if collectionService:HasTag(anchor, "Wrappable") then
			collectionService:AddTag(replacement, "Wrappable")
		end
	end)
	replacement.Parent = parent

	if not replacement.Anchored then
		local weld = Instance.new("WeldConstraint")
		weld.Name = "__MeowBowReplacementWeld"
		weld.Part0 = anchor
		weld.Part1 = replacement
		weld.Parent = replacement
	end

	for _, part in ipairs(anchors) do
		hideBowMeshAnchor(part)
	end
	return true
end

local function getBowMeshSignature(profile)
	local size = profile.ReplacementSize or Vector3.zero
	return table.concat({
		table.concat(profile.BodyMeshIds or {}, ","),
		table.concat(profile.ArrowMeshIds or {}, ","),
		tostring(profile.BodyReplacementMeshId or ""),
		tostring(profile.BodyReplacementTextureId or ""),
		tostring(profile.ArrowReplacementMeshId or ""),
		tostring(profile.ArrowReplacementTextureId or ""),
		tostring(size.X),
		tostring(size.Y),
		tostring(size.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

local function applyBowMeshProfile(root, profile)
	if typeof(root) ~= "Instance" or not profile then return false end
	local signature = getBowMeshSignature(profile)
	if root:GetAttribute("__MeowBowMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowBowMeshSignature") == signature
		and (root:GetAttribute("__MeowBowMeshCount") or 0) > 0 then
		return true
	end

	local bodyParts, arrowParts, seenParts = {}, {}, {}
	local function collectIfTarget(obj)
		local part = getMeshLikePart(obj)
		if not part or seenParts[part] then return end
		if meshMatchesAnyAssetId(obj, profile.BodyMeshIds) then
			seenParts[part] = true
			table.insert(bodyParts, part)
		elseif meshMatchesAnyAssetId(obj, profile.ArrowMeshIds) then
			seenParts[part] = true
			table.insert(arrowParts, part)
		end
	end

	collectIfTarget(root)
	for _, obj in ipairs(root:GetDescendants()) do
		collectIfTarget(obj)
	end

	local applied = 0
	if createBowReplacementMeshPart(root, bodyParts, "__MeowCustomBowBody", profile.BodyReplacementMeshId, profile.BodyReplacementTextureId, profile) then
		applied += 1
	end
	if createBowReplacementMeshPart(root, arrowParts, "__MeowCustomBowArrow", profile.ArrowReplacementMeshId, profile.ArrowReplacementTextureId, profile) then
		applied += 1
	end

	root:SetAttribute("__MeowBowMeshSkin", profile.Skin)
	root:SetAttribute("__MeowBowMeshSignature", signature)
	root:SetAttribute("__MeowBowMeshCount", applied)
	return applied > 0
end

local function hideAssaultRifleMeshAnchor(part, anchorType)
	if not (part and part:IsA("BasePart")) then return false end
	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	pcall(function() part.CastShadow = false end)
	pcall(function() part.Size = Vector3.new(0.001, 0.001, 0.001) end)
	part:SetAttribute("__MeowAssaultRifleHiddenAnchor", true)
	part:SetAttribute("__MeowAssaultRifleAnchorType", anchorType or "Part")
	part:SetAttribute("IgnoreObject", true)
	part:SetAttribute("IgnoreTransparency", true)
	pcall(function() part:RemoveTag("Wrappable") end)
	pcall(function() collectionService:RemoveTag(part, "Wrappable") end)
	if part:IsA("MeshPart") then
		pcall(function() part.TextureID = "" end)
		pcall(function() part.MeshId = "" end)
	end
	for _, child in ipairs(part:GetDescendants()) do
		if child:IsA("Decal") or child:IsA("Texture") then
			child.Transparency = 1
		elseif child:IsA("SurfaceAppearance") then
			child:Destroy()
		elseif child:IsA("SpecialMesh") then
			child.Scale = Vector3.zero
			pcall(function() child.MeshId = "" end)
			pcall(function() child.TextureId = "" end)
		elseif child:IsA("Highlight") then
			child.Enabled = false
		end
	end
	return true
end

local function createAssaultRifleReplacementMeshPart(root, anchor, replacementName, meshId, textureId, cframe, profile)
	if not (anchor and anchor:IsA("BasePart")) then return false end
	local parent = anchor.Parent or root
	if not parent then return false end

	local replacement = Instance.new("MeshPart")
	replacement.Name = replacementName
	replacement.Size = profile.ReplacementSize or Vector3.new(0.35, 0.35, 0.35)
	replacement.CFrame = cframe or anchor.CFrame
	replacement.Anchored = anchor.Anchored
	replacement.CanCollide = false
	replacement.CanTouch = false
	replacement.CanQuery = false
	replacement.Massless = true
	replacement.Transparency = 0
	replacement.LocalTransparencyModifier = 0
	replacement.Color = Color3.fromRGB(255, 255, 255)
	pcall(function() replacement.MeshId = meshId end)
	pcall(function() replacement.TextureID = textureId or "" end)
	pcall(function() replacement.Material = anchor.Material end)
	pcall(function() replacement.CastShadow = false end)
	replacement:SetAttribute("__MeowCustomAssaultRifleMesh", true)
	replacement:SetAttribute("__MeowAssaultRifleReplacementMeshPart", true)
	replacement:SetAttribute("IgnoreTransparency", true)

	local wrapGroup = anchor:GetAttribute("WrapGroup")
	if wrapGroup ~= nil then
		replacement:SetAttribute("WrapGroup", wrapGroup)
	end
	pcall(function()
		if collectionService:HasTag(anchor, "Wrappable") then
			collectionService:AddTag(replacement, "Wrappable")
		end
	end)
	replacement.Parent = parent

	if not replacement.Anchored then
		local weld = Instance.new("WeldConstraint")
		weld.Name = "__MeowAssaultRifleReplacementWeld"
		weld.Part0 = anchor
		weld.Part1 = replacement
		weld.Parent = replacement
	end

	return true
end

local function getAssaultRifleMeshSignature(profile)
	local size = profile.ReplacementSize or Vector3.zero
	local replacementOffset = profile.ReplacementOffset or Vector3.zero
	local magazineOffset = profile.MagazineOffset or Vector3.zero
	return table.concat({
		table.concat(profile.BodyMeshIds or {}, ","),
		table.concat(profile.BoltMeshIds or {}, ","),
		table.concat(profile.MagazineMeshIds or {}, ","),
		table.concat(profile.ReloadMagazineMeshIds or {}, ","),
		tostring(profile.BodyReplacementMeshId or ""),
		tostring(profile.BodyReplacementTextureId or ""),
		tostring(profile.MagazineReplacementMeshId or ""),
		tostring(profile.MagazineReplacementTextureId or ""),
		tostring(profile.ReloadMagazineReplacementMeshId or ""),
		tostring(profile.ReloadMagazineReplacementTextureId or ""),
		tostring(size.X),
		tostring(size.Y),
		tostring(size.Z),
		tostring(replacementOffset.X),
		tostring(replacementOffset.Y),
		tostring(replacementOffset.Z),
		tostring(magazineOffset.X),
		tostring(magazineOffset.Y),
		tostring(magazineOffset.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

local function applyAssaultRifleMeshProfile(root, profile)
	if typeof(root) ~= "Instance" or not profile then return false end
	local signature = getAssaultRifleMeshSignature(profile)
	if root:GetAttribute("__MeowAssaultRifleMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowAssaultRifleMeshSignature") == signature
		and (root:GetAttribute("__MeowAssaultRifleMeshCount") or 0) > 0 then
		return true
	end

	for _, descendant in ipairs(root:GetDescendants()) do
		if descendant:GetAttribute("__MeowAssaultRifleReplacementMeshPart") then
			descendant:Destroy()
		end
	end

	local bodyParts, magazineParts, reloadMagazineParts, boltParts, seenParts = {}, {}, {}, {}, {}
	local function collectIfTarget(obj)
		local part = getMeshLikePart(obj)
		if not part or seenParts[part] then return end
		local previousType = part:GetAttribute("__MeowAssaultRifleAnchorType")
		local isReloadMagazine = previousType == "ReloadMagazine"
			or (meshMatchesAnyAssetId(obj, profile.ReloadMagazineMeshIds) and namePathContains(obj, "reload"))
		if previousType == "Body" or meshMatchesAnyAssetId(obj, profile.BodyMeshIds) then
			seenParts[part] = true
			table.insert(bodyParts, part)
		elseif isReloadMagazine then
			seenParts[part] = true
			table.insert(reloadMagazineParts, part)
		elseif previousType == "Magazine" or meshMatchesAnyAssetId(obj, profile.MagazineMeshIds) or meshMatchesAnyAssetId(obj, profile.ReloadMagazineMeshIds) then
			seenParts[part] = true
			table.insert(magazineParts, part)
		elseif previousType == "Bolt" or meshMatchesAnyAssetId(obj, profile.BoltMeshIds) then
			seenParts[part] = true
			table.insert(boltParts, part)
		end
	end

	collectIfTarget(root)
	for _, obj in ipairs(root:GetDescendants()) do
		collectIfTarget(obj)
	end

	local bodyAnchor = bodyParts[1] or magazineParts[1] or boltParts[1]
	local magazineAnchor = magazineParts[1] or bodyAnchor
	local reloadMagazineAnchor = reloadMagazineParts[1] or magazineAnchor
	local bodyCFrame = bodyParts[1] and getReplacementAverageCFrame(bodyParts) or (bodyAnchor and bodyAnchor.CFrame) or CFrame.identity
	local reloadMagazineCFrame = reloadMagazineParts[1] and getReplacementAverageCFrame(reloadMagazineParts) or bodyCFrame
	local replacementOffset = profile.ReplacementOffset or Vector3.zero
	local magazineOffset = profile.MagazineOffset or Vector3.zero
	bodyCFrame = bodyCFrame * CFrame.new(replacementOffset)
	reloadMagazineCFrame = reloadMagazineCFrame * CFrame.new(replacementOffset)
	local applied = 0
	if createAssaultRifleReplacementMeshPart(root, bodyAnchor, "__MeowCustomAssaultRifleBody", profile.BodyReplacementMeshId, profile.BodyReplacementTextureId, bodyCFrame, profile) then
		applied += 1
	end
	if createAssaultRifleReplacementMeshPart(root, magazineAnchor, "__MeowCustomAssaultRifleMagazine", profile.MagazineReplacementMeshId, profile.MagazineReplacementTextureId, bodyCFrame * CFrame.new(magazineOffset), profile) then
		applied += 1
	end
	if reloadMagazineParts[1] and createAssaultRifleReplacementMeshPart(root, reloadMagazineAnchor, "__MeowCustomAssaultRifleReloadMagazine", profile.ReloadMagazineReplacementMeshId or profile.MagazineReplacementMeshId, profile.ReloadMagazineReplacementTextureId or profile.MagazineReplacementTextureId, reloadMagazineCFrame, profile) then
		applied += 1
	end

	for _, part in ipairs(bodyParts) do
		hideAssaultRifleMeshAnchor(part, "Body")
	end
	for _, part in ipairs(magazineParts) do
		hideAssaultRifleMeshAnchor(part, "Magazine")
	end
	for _, part in ipairs(reloadMagazineParts) do
		hideAssaultRifleMeshAnchor(part, "ReloadMagazine")
	end
	for _, part in ipairs(boltParts) do
		hideAssaultRifleMeshAnchor(part, "Bolt")
	end

	root:SetAttribute("__MeowAssaultRifleMeshSkin", profile.Skin)
	root:SetAttribute("__MeowAssaultRifleMeshSignature", signature)
	root:SetAttribute("__MeowAssaultRifleMeshCount", applied)
	return applied > 0
end

function __MeowHideSniperMeshAnchor(part, anchorType)
	if not (part and part:IsA("BasePart")) then return false end
	part.Transparency = 1
	part.LocalTransparencyModifier = 1
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	pcall(function() part.CastShadow = false end)
	pcall(function() part.Material = Enum.Material.SmoothPlastic end)
	pcall(function() part.Reflectance = 0 end)
	pcall(function() part.Size = Vector3.new(0.001, 0.001, 0.001) end)
	part:SetAttribute("__MeowHiddenSniperMesh", true)
	part:SetAttribute("__MeowCustomSniperHiddenPart", true)
	part:SetAttribute("__MeowSniperAnchorType", anchorType or "Part")
	part:SetAttribute("IgnoreObject", true)
	part:SetAttribute("IgnoreTransparency", true)
	part:SetAttribute("WrapGroup", 0)
	pcall(function() part:RemoveTag("Wrappable") end)
	pcall(function() collectionService:RemoveTag(part, "Wrappable") end)
	if part:IsA("MeshPart") then
		pcall(function() part.TextureID = "" end)
		pcall(function() part.MeshId = "" end)
	end
	for _, child in ipairs(part:GetDescendants()) do
		if child:IsA("Decal") or child:IsA("Texture") then
			child.Transparency = 1
		elseif child:IsA("SurfaceAppearance") then
			child:Destroy()
		elseif child:IsA("SpecialMesh") then
			child.Scale = Vector3.zero
			pcall(function() child.MeshId = "" end)
			pcall(function() child.TextureId = "" end)
		elseif child:IsA("Highlight") then
			child.Enabled = false
		end
	end
	return true
end

function __MeowOffsetSniperVisibleAnchor(part, anchorType, offset)
	if not (part and part:IsA("BasePart")) then return false end
	local originalCFrame = part:GetAttribute("__MeowSniperOriginalCFrame")
	if typeof(originalCFrame) ~= "CFrame" then
		originalCFrame = part.CFrame
		part:SetAttribute("__MeowSniperOriginalCFrame", originalCFrame)
	end
	part.CFrame = originalCFrame * CFrame.new(offset or Vector3.zero)
	part:SetAttribute("__MeowSniperAnchorType", anchorType or "Part")
	part:SetAttribute("__MeowSniperVisibleOffset", true)
	return true
end

local function hideSniperMeshId(root, assetId)
	local parts = {}
	if typeof(root) ~= "Instance" or not assetId then return parts end
	local seen = {}

	local function hideIfMatch(obj)
		if not meshMatchesAssetId(obj, assetId) then return end
		local part = getMeshLikePart(obj)
		if part and not seen[part] then
			seen[part] = true
			if __MeowHideSniperMeshAnchor(part) then
				table.insert(parts, part)
			end
		elseif obj:IsA("SpecialMesh") then
			obj.Scale = Vector3.zero
		end
	end

	hideIfMatch(root)
	for _, obj in ipairs(root:GetDescendants()) do
		hideIfMatch(obj)
	end
	return parts
end

local function getAverageCFrame(parts)
	local first = parts[1]
	if not first then return CFrame.identity end
	local position = Vector3.zero
	for _, part in ipairs(parts) do
		position += part.Position
	end
	position /= #parts
	return CFrame.new(position) * (first.CFrame - first.CFrame.Position)
end

function __MeowCreateSniperReplacementMeshPart(root, anchor, replacementName, meshId, textureId, cframe, profile)
	if not (anchor and anchor:IsA("BasePart")) then return false end
	local parent = anchor.Parent or root
	if not parent then return false end

	local replacement = Instance.new("MeshPart")
	replacement.Name = replacementName
	pcall(function() replacement.MeshId = meshId end)
	pcall(function() replacement.TextureID = textureId or "" end)
	replacement.Size = profile.ReplacementSize or Vector3.new(0.05, 0.05, 0.05)
	replacement.CFrame = cframe or anchor.CFrame
	replacement.Anchored = anchor.Anchored
	replacement.CanCollide = false
	replacement.CanTouch = false
	replacement.CanQuery = false
	replacement.Massless = true
	replacement.Transparency = 0
	replacement.LocalTransparencyModifier = 0
	replacement.Color = Color3.fromRGB(255, 255, 255)
	pcall(function() replacement.Material = anchor.Material end)
	pcall(function() replacement.CastShadow = false end)
	replacement:SetAttribute("__MeowCustomSniperReplacement", true)
	replacement:SetAttribute("WrapGroup", 1)
	replacement:SetAttribute("IgnoreTransparency", true)
	pcall(function() replacement:AddTag("Wrappable") end)
	pcall(function() collectionService:AddTag(replacement, "Wrappable") end)
	replacement.Parent = parent

	if not replacement.Anchored then
		local weld = Instance.new("WeldConstraint")
		weld.Name = "__MeowCustomSniperReplacementWeld"
		weld.Part0 = anchor
		weld.Part1 = replacement
		weld.Parent = replacement
	end
	return true
end

local function setupSniperReplacementPart(root, profile, bodyParts)
	local anchor = bodyParts[1]
	if not anchor then return false end
	for _, descendant in ipairs(root:GetDescendants()) do
		if descendant:GetAttribute("__MeowCustomSniperReplacement") then
			descendant:Destroy()
		end
	end

	return __MeowCreateSniperReplacementMeshPart(
		root,
		anchor,
		"__MeowCustomSniperReplacement",
		profile.ReplacementMeshId,
		profile.ReplacementTextureId,
		getAverageCFrame(bodyParts) * CFrame.new(profile.ReplacementOffset or Vector3.zero),
		profile
	)
end

local function getSniperMeshSignature(profile)
	local body = table.concat(profile.BodyMeshIds or {}, ",")
	local remove = table.concat(profile.RemoveMeshIds or {}, ",")
	local magazine = table.concat(profile.MagazineMeshIds or {}, ",")
	local bullet = table.concat(profile.BulletMeshIds or {}, ",")
	local size = profile.ReplacementSize or Vector3.zero
	local offset = profile.ReplacementOffset or Vector3.zero
	local bulletOffset = profile.BulletOffset or Vector3.zero
	return table.concat({
		body,
		remove,
		magazine,
		bullet,
		tostring(profile.ReplacementMeshId or ""),
		tostring(profile.ReplacementTextureId or ""),
		tostring(profile.BodyReplacementMeshId or ""),
		tostring(profile.BodyReplacementTextureId or ""),
		tostring(profile.ScopeReplacementMeshId or ""),
		tostring(profile.ScopeReplacementTextureId or ""),
		tostring(profile.MagazineReplacementMeshId or ""),
		tostring(profile.MagazineReplacementTextureId or ""),
		tostring(size.X),
		tostring(size.Y),
		tostring(size.Z),
		tostring(offset.X),
		tostring(offset.Y),
		tostring(offset.Z),
		tostring((profile.ScopeOffset or Vector3.zero).X),
		tostring((profile.ScopeOffset or Vector3.zero).Y),
		tostring((profile.ScopeOffset or Vector3.zero).Z),
		tostring((profile.MagazineOffset or Vector3.zero).X),
		tostring((profile.MagazineOffset or Vector3.zero).Y),
		tostring((profile.MagazineOffset or Vector3.zero).Z),
		tostring(bulletOffset.X),
		tostring(bulletOffset.Y),
		tostring(bulletOffset.Z),
		tostring(profile.ReplacementVersion or 1)
	}, "|")
end

function __MeowApplySniperMultiMeshProfile(root, profile)
	for _, descendant in ipairs(root:GetDescendants()) do
		if descendant:GetAttribute("__MeowCustomSniperReplacement") then
			descendant:Destroy()
		end
	end

	local bodyParts, magazineParts, bulletParts, removeParts, seenParts = {}, {}, {}, {}, {}
	local function collectIfTarget(obj)
		local part = getMeshLikePart(obj)
		if not part or seenParts[part] then return end
		local previousType = part:GetAttribute("__MeowSniperAnchorType")
		if previousType == "Body" or meshMatchesAnyAssetId(obj, profile.BodyMeshIds) then
			seenParts[part] = true
			table.insert(bodyParts, part)
		elseif previousType == "Magazine" or meshMatchesAnyAssetId(obj, profile.MagazineMeshIds) then
			seenParts[part] = true
			table.insert(magazineParts, part)
		elseif previousType == "Bullet" or meshMatchesAnyAssetId(obj, profile.BulletMeshIds) then
			seenParts[part] = true
			table.insert(bulletParts, part)
		elseif previousType == "Remove" or meshMatchesAnyAssetId(obj, profile.RemoveMeshIds) then
			seenParts[part] = true
			table.insert(removeParts, part)
		end
	end

	collectIfTarget(root)
	for _, obj in ipairs(root:GetDescendants()) do
		collectIfTarget(obj)
	end

	local bodyAnchor = bodyParts[1] or magazineParts[1]
	local magazineAnchor = magazineParts[1] or bodyAnchor
	if not bodyAnchor then return false end

	local offset = profile.ReplacementOffset or Vector3.zero
	local bodyCFrame = (bodyParts[1] and getReplacementAverageCFrame(bodyParts) or bodyAnchor.CFrame) * CFrame.new(offset)
	local scopeCFrame = bodyCFrame * CFrame.new(profile.ScopeOffset or Vector3.zero)
	local magazineCFrame = bodyCFrame * CFrame.new(profile.MagazineOffset or Vector3.zero)
	local applied = 0
	if __MeowCreateSniperReplacementMeshPart(root, bodyAnchor, "__MeowCustomSniperReplacement", profile.BodyReplacementMeshId, profile.BodyReplacementTextureId, bodyCFrame, profile) then
		applied += 1
	end
	if __MeowCreateSniperReplacementMeshPart(root, bodyAnchor, "__MeowCustomSniperScope", profile.ScopeReplacementMeshId, profile.ScopeReplacementTextureId, scopeCFrame, profile) then
		applied += 1
	end
	if __MeowCreateSniperReplacementMeshPart(root, magazineAnchor, "__MeowCustomSniperMagazine", profile.MagazineReplacementMeshId, profile.MagazineReplacementTextureId, magazineCFrame, profile) then
		applied += 1
	end

	for _, part in ipairs(bodyParts) do
		__MeowHideSniperMeshAnchor(part, "Body")
	end
	for _, part in ipairs(magazineParts) do
		__MeowHideSniperMeshAnchor(part, "Magazine")
	end
	for _, part in ipairs(bulletParts) do
		__MeowOffsetSniperVisibleAnchor(part, "Bullet", profile.BulletOffset or Vector3.zero)
	end
	for _, part in ipairs(removeParts) do
		__MeowHideSniperMeshAnchor(part, "Remove")
	end
	return applied > 0
end

local function applySniperMeshProfile(root, profile)
	if typeof(root) ~= "Instance" or not profile then return false end
	local signature = getSniperMeshSignature(profile)
	if root:GetAttribute("__MeowSniperMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowSniperMeshSignature") == signature then
		return true
	end

	local applied
	if profile.BodyReplacementMeshId or profile.ScopeReplacementMeshId or profile.MagazineReplacementMeshId then
		applied = __MeowApplySniperMultiMeshProfile(root, profile)
		if not applied then return false end
		root:SetAttribute("__MeowSniperMeshSkin", profile.Skin)
		root:SetAttribute("__MeowSniperMeshSignature", signature)
		return true
	end

	local bodyParts = {}
	for _, meshId in ipairs(profile.BodyMeshIds or {}) do
		for _, part in ipairs(hideSniperMeshId(root, meshId)) do
			table.insert(bodyParts, part)
		end
	end
	for _, meshId in ipairs(profile.RemoveMeshIds or {}) do
		hideSniperMeshId(root, meshId)
	end

	if not setupSniperReplacementPart(root, profile, bodyParts) then
		return false
	end
	root:SetAttribute("__MeowSniperMeshSkin", profile.Skin)
	root:SetAttribute("__MeowSniperMeshSignature", signature)
	return true
end

local function applyTripminePartVisual(part, profile)
	if not (part and part:IsA("BasePart")) then return end
	local color = profile.Color
	if color then
		part.Color = color
		part.BrickColor = BrickColor.new(color)
	end
	part.Material = profile.Material or Enum.Material.SmoothPlastic
	if profile.Reflectance then
		part.Reflectance = profile.Reflectance
	end
	part.Transparency = 0
	part.LocalTransparencyModifier = 0
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	if part:GetAttribute("WrapGroup") == nil then
		part:SetAttribute("WrapGroup", 1)
	end
	part:SetAttribute("IgnoreTransparency", true)
	pcall(function() part:AddTag("Wrappable") end)
	pcall(function() collectionService:AddTag(part, "Wrappable") end)
end

local function addTripmineExtraMeshPart(basePart, meshId, meshScale, profile, index)
	if not (basePart and basePart:IsA("BasePart") and basePart.Parent) then return nil end
	local overlay = Instance.new("Part")
	overlay.Name = "__MeowCustomTripmineMeshExtra" .. tostring(index or "")
	overlay.Anchored = basePart.Anchored
	overlay.CFrame = basePart.CFrame
	overlay.Size = basePart.Size
	overlay:SetAttribute("__MeowCustomTripmineMeshPart", true)
	overlay:SetAttribute("__MeowCustomTripmineExtraMesh", true)
	applyTripminePartVisual(overlay, profile)

	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.FileMesh
	mesh.MeshId = meshId
	if profile.ClearTexture then
		pcall(function() mesh.TextureId = "" end)
	elseif profile.TextureId then
		pcall(function() mesh.TextureId = profile.TextureId end)
	end
	mesh.Scale = meshScale
	pcall(function() mesh.VertexColor = Vector3.new(1, 1, 1) end)
	mesh.Parent = overlay
	overlay.Parent = basePart.Parent

	local weld = Instance.new("WeldConstraint")
	weld.Name = "__MeowCustomTripmineMeshExtraWeld"
	weld.Part0 = basePart
	weld.Part1 = overlay
	weld.Parent = overlay
	return overlay
end

local function applyTripmineMeshProfile(root, profile, worldVisual)
	if typeof(root) ~= "Instance" then return false end
	if not profile then return false end
	local meshIds = getTripmineMeshIds(profile)
	if #meshIds == 0 then return false end
	local extraMeshScale = getTripmineExtraMeshScale(profile, worldVisual)
	local meshSignature = getTripmineMeshSignature(profile, worldVisual)
	local meshScale = (worldVisual and profile.WorldScale) or profile.Scale or 1
	if root:GetAttribute("__MeowTripmineMeshSkin") == profile.Skin
		and root:GetAttribute("__MeowCustomTripmineMeshIds") == meshSignature
		and root:GetAttribute("__MeowCustomTripmineMeshScale") == meshScale then
		return true
	end
	removeCustomTripmineExtraMeshes(root)
	removeTripmineMeshAsset(root, profile.RemoveMeshId or profile.HideMeshId)
	local target = findCustomTripmineMeshTarget(root, profile)
	if not target then return false end
	local customPart

	if target:IsA("SpecialMesh") then
		pcall(function() target.MeshType = Enum.MeshType.FileMesh end)
		target.MeshId = meshIds[1]
		if profile.TextureId then
			pcall(function() target.TextureId = profile.TextureId end)
		elseif profile.ClearTexture then
			pcall(function() target.TextureId = "" end)
		end
		target.Scale = target.Scale * meshScale
		pcall(function() target.VertexColor = Vector3.new(1, 1, 1) end)
		customPart = target.Parent
		applyTripminePartVisual(customPart, profile)
		for index = 2, #meshIds do
			addTripmineExtraMeshPart(customPart, meshIds[index], scaleTripmineMeshVector(target.Scale, extraMeshScale), profile, index)
		end
	elseif target:IsA("MeshPart") then
		local originalSize = target.Size
		local okMesh = pcall(function()
			target.MeshId = meshIds[1]
		end)
		if profile.TextureId then
			pcall(function() target.TextureID = profile.TextureId end)
		elseif profile.ClearTexture then
			pcall(function() target.TextureID = "" end)
		end
		applyTripminePartVisual(target, profile)
		if okMesh then
			pcall(function()
				target.Size = originalSize * meshScale
			end)
			customPart = target
			for index = 2, #meshIds do
				addTripmineExtraMeshPart(target, meshIds[index], scaleTripmineMeshVector(Vector3.new(1, 1, 1), extraMeshScale), profile, index)
			end
		elseif target.Parent then
			pcall(function()
				target.Transparency = 1
				target.LocalTransparencyModifier = 1
			end)
			local overlay = target.Parent:FindFirstChild("__MeowCustomTripmineMesh")
			if not (overlay and overlay:IsA("BasePart")) then
				overlay = Instance.new("Part")
				overlay.Name = "__MeowCustomTripmineMesh"
				overlay.Anchored = target.Anchored
				overlay.CanCollide = false
				overlay.CanTouch = false
				overlay.CanQuery = false
				overlay.Massless = true
				overlay.Parent = target.Parent
			end
			overlay.Size = originalSize
			overlay.CFrame = target.CFrame
			applyTripminePartVisual(overlay, profile)
			local mesh = overlay:FindFirstChildOfClass("SpecialMesh") or Instance.new("SpecialMesh")
			mesh.MeshType = Enum.MeshType.FileMesh
			mesh.MeshId = meshIds[1]
			if profile.TextureId then
				pcall(function() mesh.TextureId = profile.TextureId end)
			elseif profile.ClearTexture then
				pcall(function() mesh.TextureId = "" end)
			end
			mesh.Scale = Vector3.new(meshScale, meshScale, meshScale)
			pcall(function() mesh.VertexColor = Vector3.new(1, 1, 1) end)
			mesh.Parent = overlay
			overlay:SetAttribute("__MeowCustomTripmineMeshPart", true)
			customPart = overlay
			for index = 2, #meshIds do
				addTripmineExtraMeshPart(overlay, meshIds[index], scaleTripmineMeshVector(meshScale, extraMeshScale), profile, index)
			end
			if not overlay:FindFirstChild("__MeowCustomTripmineMeshWeld") then
				local weld = Instance.new("WeldConstraint")
				weld.Name = "__MeowCustomTripmineMeshWeld"
				weld.Part0 = target
				weld.Part1 = overlay
				weld.Parent = overlay
			end
		end
	end

	if customPart and customPart:IsA("BasePart") then
		customPart:SetAttribute("__MeowCustomTripmineMeshPart", true)
	end
	root:SetAttribute("__MeowTripmineMeshSkin", profile.Skin)
	root:SetAttribute("__MeowCustomTripmineMeshId", meshIds[1])
	root:SetAttribute("__MeowCustomTripmineMeshIds", meshSignature)
	root:SetAttribute("__MeowCustomTripmineMeshScale", meshScale)
	return true
end

local function applyVirtualViewModelAssetOverrides(cosmeticName, asset, worldAsset)
	local profile = TRIPMINE_MESH_SKIN_OVERRIDES[cosmeticName]
	if profile then
		applyTripmineMeshProfile(asset, profile)
	end
	local daggerProfile = DAGGERS_MESH_SKIN_OVERRIDES[cosmeticName]
	if daggerProfile then
		applyDaggerMeshProfile(asset, daggerProfile)
	end
	local satchelProfile = getSatchelMeshProfileForAsset(cosmeticName, worldAsset)
	if satchelProfile then
		applySatchelMeshProfile(asset, satchelProfile)
	end
	local rpgProfile = RPG_MESH_SKIN_OVERRIDES[cosmeticName]
	if rpgProfile then
		applyRpgMeshProfile(asset, rpgProfile)
	end
	local fistsProfile = FISTS_MESH_SKIN_OVERRIDES[cosmeticName]
	if fistsProfile then
		applyFistsMeshProfile(asset, fistsProfile)
	end
	local bowProfile = BOW_MESH_SKIN_OVERRIDES[cosmeticName]
	if bowProfile then
		applyBowMeshProfile(asset, bowProfile)
	end
	local assaultRifleProfile = ASSAULT_RIFLE_MESH_SKIN_OVERRIDES[cosmeticName]
	if assaultRifleProfile then
		applyAssaultRifleMeshProfile(asset, assaultRifleProfile)
	end
	local sniperProfile = SNIPER_MESH_SKIN_OVERRIDES[cosmeticName]
	if sniperProfile then
		applySniperMeshProfile(asset, sniperProfile)
	end
end

local function shouldRebuildVirtualViewModelAsset(cosmeticName, asset, worldAsset)
	local profile = TRIPMINE_MESH_SKIN_OVERRIDES[cosmeticName]
	if profile then
		local meshIds = getTripmineMeshIds(profile)
		return not asset
			or asset:GetAttribute("__MeowTripmineMeshSkin") ~= profile.Skin
			or asset:GetAttribute("__MeowCustomTripmineMeshIds") ~= getTripmineMeshSignature(profile)
			or asset:GetAttribute("__MeowCustomTripmineMeshScale") ~= (profile.Scale or 1)
			or asset:GetAttribute("__MeowCustomTripmineMeshId") ~= meshIds[1]
	end
	local sniperProfile = SNIPER_MESH_SKIN_OVERRIDES[cosmeticName]
	if sniperProfile then
		return not asset
			or asset:GetAttribute("__MeowSniperMeshSkin") ~= sniperProfile.Skin
			or asset:GetAttribute("__MeowSniperMeshSignature") ~= getSniperMeshSignature(sniperProfile)
			or not asset:FindFirstChild("__MeowCustomSniperReplacement", true)
	end
	local daggerProfile = DAGGERS_MESH_SKIN_OVERRIDES[cosmeticName]
	if daggerProfile then
		return not asset
			or asset:GetAttribute("__MeowDaggerMeshSkin") ~= daggerProfile.Skin
			or asset:GetAttribute("__MeowDaggerMeshSignature") ~= getDaggerMeshSignature(daggerProfile)
			or (asset:GetAttribute("__MeowDaggerMeshCount") or 0) <= 0
	end
	local satchelProfile = getSatchelMeshProfileForAsset(cosmeticName, worldAsset)
	if satchelProfile then
		return not asset
			or asset:GetAttribute("__MeowSatchelMeshSkin") ~= satchelProfile.Skin
			or asset:GetAttribute("__MeowSatchelMeshSignature") ~= getSatchelMeshSignature(satchelProfile)
			or (asset:GetAttribute("__MeowSatchelMeshCount") or 0) <= 0
	end
	local rpgProfile = RPG_MESH_SKIN_OVERRIDES[cosmeticName]
	if rpgProfile then
		return not asset
			or asset:GetAttribute("__MeowRpgMeshSkin") ~= rpgProfile.Skin
			or asset:GetAttribute("__MeowRpgMeshSignature") ~= getRpgMeshSignature(rpgProfile)
			or asset:GetAttribute("__MeowRpgRocketVisible") ~= false
			or ((asset:GetAttribute("__MeowRpgMeshCount") or 0) + (asset:GetAttribute("__MeowRpgHiddenCount") or 0)) <= 0
	end
	local fistsProfile = FISTS_MESH_SKIN_OVERRIDES[cosmeticName]
	if fistsProfile then
		return not asset
			or asset:GetAttribute("__MeowFistsMeshSkin") ~= fistsProfile.Skin
			or asset:GetAttribute("__MeowFistsMeshSignature") ~= getFistsMeshSignature(fistsProfile)
			or (asset:GetAttribute("__MeowFistsMeshCount") or 0) <= 0
	end
	local bowProfile = BOW_MESH_SKIN_OVERRIDES[cosmeticName]
	if bowProfile then
		return not asset
			or asset:GetAttribute("__MeowBowMeshSkin") ~= bowProfile.Skin
			or asset:GetAttribute("__MeowBowMeshSignature") ~= getBowMeshSignature(bowProfile)
			or (asset:GetAttribute("__MeowBowMeshCount") or 0) <= 0
	end
	local assaultRifleProfile = ASSAULT_RIFLE_MESH_SKIN_OVERRIDES[cosmeticName]
	if assaultRifleProfile then
		return not asset
			or asset:GetAttribute("__MeowAssaultRifleMeshSkin") ~= assaultRifleProfile.Skin
			or asset:GetAttribute("__MeowAssaultRifleMeshSignature") ~= getAssaultRifleMeshSignature(assaultRifleProfile)
			or (asset:GetAttribute("__MeowAssaultRifleMeshCount") or 0) <= 0
	end
	return cosmeticName == DICE_TRIPMINE_SKIN
		and asset
		and asset:GetAttribute("__MeowRightArmRetargeted")
end

local function ensureVirtualViewModel(cosmeticName, itemName, viewModelName)
	local sourceInfo = ilib.ViewModels and ilib.ViewModels[viewModelName]
	if not sourceInfo then return nil end

	if cosmeticName ~= viewModelName then
		local usesSourceAnimations = SNIPER_MESH_SKIN_OVERRIDES[cosmeticName] or DAGGERS_MESH_SKIN_OVERRIDES[cosmeticName] or SATCHEL_MESH_SKIN_OVERRIDES[cosmeticName] or RPG_MESH_SKIN_OVERRIDES[cosmeticName] or FISTS_MESH_SKIN_OVERRIDES[cosmeticName] or BOW_MESH_SKIN_OVERRIDES[cosmeticName] or ASSAULT_RIFLE_MESH_SKIN_OVERRIDES[cosmeticName] or cosmeticName == KNIFE_CUSTOM_SKIN or cosmeticName == "Grenade (Custom Skin)" or cosmeticName == "Molotov (Custom Skin)" or cosmeticName == "Satchel (Custom Skin)" or cosmeticName == "Smoke Grenade (Custom Skin)" or cosmeticName == "Warpstone (Custom Skin)" or cosmeticName == "sky"
		local animationInfo = usesSourceAnimations and sourceInfo or ilib.ViewModels[itemName]
		local baseInfo = animationInfo or sourceInfo
		local virtualInfo = table.clone(sourceInfo)
		if type(baseInfo.Animations) == "table" then
			virtualInfo.Animations = table.clone(baseInfo.Animations)
		end
		ilib.ViewModels[cosmeticName] = virtualInfo

		pcall(function()
			local viewModelAssets = lps.Assets and lps.Assets:FindFirstChild("ViewModels")
			if not viewModelAssets then return end
			local existingAsset = findDescendantByName(viewModelAssets, cosmeticName)
			if existingAsset then
				if shouldRebuildVirtualViewModelAsset(cosmeticName, existingAsset, false) then
					existingAsset:Destroy()
				else
					applyVirtualViewModelAssetOverrides(cosmeticName, existingAsset, false)
					return
				end
			end

			local sourceAsset = findDescendantByName(viewModelAssets, viewModelName)
			if sourceAsset then
				local clonedAsset = sourceAsset:Clone()
				clonedAsset.Name = cosmeticName
				applyVirtualViewModelAssetOverrides(cosmeticName, clonedAsset, false)
				clonedAsset.Parent = viewModelAssets
			end
		end)

		pcall(function()
			local throwables = lps.Assets and lps.Assets:FindFirstChild("Throwables")
			if not throwables then return end
			local existingThrowable = throwables:FindFirstChild(cosmeticName)
			if existingThrowable then
				if shouldRebuildVirtualViewModelAsset(cosmeticName, existingThrowable, true) then
					existingThrowable:Destroy()
				else
					applyVirtualViewModelAssetOverrides(cosmeticName, existingThrowable, true)
					return
				end
			end
			local sourceThrowable = findDescendantByName(throwables, viewModelName)
			if sourceThrowable then
				local clonedThrowable = sourceThrowable:Clone()
				clonedThrowable.Name = cosmeticName
				applyVirtualViewModelAssetOverrides(cosmeticName, clonedThrowable, true)
				clonedThrowable.Parent = throwables
			end
		end)

		pcall(function()
			if itemName ~= "Jump Pad" then return end
			local misc = lps.Assets and lps.Assets:FindFirstChild("Misc")
			local jumpPads = misc and misc:FindFirstChild("JumpPads")
			if not jumpPads then return end
			local existingJumpPad = jumpPads:FindFirstChild(cosmeticName)
			if existingJumpPad then
				if shouldRebuildVirtualViewModelAsset(cosmeticName, existingJumpPad, true) then
					existingJumpPad:Destroy()
				else
					applyVirtualViewModelAssetOverrides(cosmeticName, existingJumpPad, true)
					return
				end
			end
			local sourceJumpPad = jumpPads:FindFirstChild(viewModelName) or jumpPads:FindFirstChild("Default")
			if sourceJumpPad then
				local clonedJumpPad = sourceJumpPad:Clone()
				clonedJumpPad.Name = cosmeticName
				applyVirtualViewModelAssetOverrides(cosmeticName, clonedJumpPad, true)
				clonedJumpPad.Parent = jumpPads
			end
		end)
	end

	return sourceInfo
end

local function registerVirtualWeaponSkin(cosmeticName, itemName, viewModelName, rarity, displayName, worldViewModelName)
	local viewModelInfo = ensureVirtualViewModel(cosmeticName, itemName, viewModelName)
	if not viewModelInfo then return end
	local imageInfo = cosmeticName == DICE_TRIPMINE_SKIN and ilib.ViewModels and ilib.ViewModels["RNG Dice"] or viewModelInfo
	local image = imageInfo.Image or ""
	local imageHighResolution = imageInfo.ImageHighResolution or imageInfo.Image or ""
	local imageOverride = CUSTOM_SKIN_IMAGE_OVERRIDES[cosmeticName]
	if imageOverride then
		image = imageOverride.Image or ""
		imageHighResolution = imageOverride.ImageHighResolution or imageOverride.Image or ""
	end

	if ilib.ViewModels and ilib.ViewModels[cosmeticName] then
		ilib.ViewModels[cosmeticName].Image = image
		ilib.ViewModels[cosmeticName].ImageHighResolution = imageHighResolution
	end

	coss[cosmeticName] = {
		Rarity = rarity or "Contraband",
		Type = "Skin",
		DisplayName = displayName or cosmeticName,
		ViewModelName = cosmeticName,
		SourceViewModelName = viewModelName,
		WorldViewModelName = worldViewModelName or viewModelName,
		Image = image,
		ImageHighResolution = imageHighResolution,
		ImageScale = 3,
		ItemName = itemName,
		Owned = true,
		Unlocked = true,
		Locked = false
	}
end

local function registerVirtualWeaponSkins()
	coss["Flashbang (Custom Skin)"] = nil
	if ilib.ViewModels then
		ilib.ViewModels["Flashbang (Custom Skin)"] = nil
	end
	registerVirtualWeaponSkin(KNIFE_CUSTOM_SKIN, "Knife", "Glast Shard", "Contraband")
	registerVirtualWeaponSkin(REAVER_KNIFE_CUSTOM_SKIN, "Knife", "Pencil", "Contraband", "reaver")
	registerVirtualWeaponSkin(DAGGERS_CUSTOM_SKIN, "Daggers", "Keynais", "Contraband")
	registerVirtualWeaponSkin("Grenade (Custom Skin)", "Grenade", "Elixir", "Contraband")
	registerVirtualWeaponSkin("Grenade Raze", "Grenade", "Glorious Grenade", "Contraband", "Raze")
	registerVirtualWeaponSkin("sky", "Flashbang", "Shining Star", "Contraband")
	registerVirtualWeaponSkin("Molotov (Custom Skin)", "Molotov", "Elixir", "Contraband", "Elixir")
	registerVirtualWeaponSkin("Satchel (Custom Skin)", "Satchel", "Elixir", "Contraband")
	registerVirtualWeaponSkin(SATCHEL_CUSTOM_SKIN, "Satchel", "Satchel", "Contraband", "Raze", SATCHEL_CUSTOM_SKIN)
	registerVirtualWeaponSkin("Smoke Grenade (Custom Skin)", "Smoke Grenade", "Elixir", "Contraband")
	registerVirtualWeaponSkin("Warpstone (Custom Skin)", "Warpstone", "Elixir", "Contraband")
	registerVirtualWeaponSkin("Scythe (Custom Skin)", "Scythe", "Scepter", "Contraband")
	registerVirtualWeaponSkin("Katana (Custom Skin)", "Katana", "Scepter", "Contraband")
	registerVirtualWeaponSkin("Spear (Custom Skin)", "Spear", "Scepter", "Contraband")
	registerVirtualWeaponSkin("Handgun (Custom Skin)", "Handgun", "Glass Cannon", "Contraband")
	registerVirtualWeaponSkin(SNIPER_CUSTOM_SKIN, "Sniper", "Keyper", "Contraband")
	registerVirtualWeaponSkin("Operator", "Sniper", "Sniper", "Contraband")
	registerVirtualWeaponSkin("Medkit (Custom Skin)", "Medkit", "RNG Dice", "Contraband")
	registerVirtualWeaponSkin(RPG_CUSTOM_SKIN, "RPG", "Nuke Launcher", "Contraband", "Raze", RPG_CUSTOM_SKIN)
	registerVirtualWeaponSkin(FISTS_CUSTOM_SKIN, "Fists", "Fists", "Contraband", "Agent")
	registerVirtualWeaponSkin(BOW_CUSTOM_SKIN, "Bow", "Frostbite Bow", "Contraband")
	registerVirtualWeaponSkin(ASSAULT_RIFLE_CUSTOM_SKIN, "Assault Rifle", "AK-47", "Contraband")
	registerVirtualWeaponSkin("Camera", "Jump Pad", "Jump Pad", "Contraband", "Camera", "Camera")
	registerVirtualWeaponSkin(DICE_TRIPMINE_SKIN, "Subspace Tripmine", "Subspace Tripmine", "Contraband", nil, DICE_TRIPMINE_SKIN)
	registerVirtualWeaponSkin(SPIKE_TRIPMINE_SKIN, "Subspace Tripmine", "Subspace Tripmine", "Contraband", "Spike", SPIKE_TRIPMINE_SKIN)
end

registerVirtualWeaponSkins()

local cdata = dctrl.CurrentData
if not cdata then
	task.spawn(function()
		repeat task.wait() until dctrl.CurrentData
		cdata = dctrl.CurrentData
	end)
end

local equip, favs = {}, {}
local cwep, vprof, lwep
local lpname = lp.Name
local fcache = {}

local function banned(n)
	if type(n) ~= "string" then return true end
	return n:find("MISSING_") or n:find("Bubblegum") or n:find("Ragdoll") or n:find("Fall Apart") or n:find("Every Finisher Ever")
end

local function toenum(n)
	if not elib then return nil end
	local ok, id = pcall(function() return elib:ToEnum(n) end)
	return ok and id or nil
end

local function clonecos(name, ctype, inv, favonly)
	if banned(name) then return nil end
	local base = coss[name]
	if not base then return nil end
	local d = table.clone(base)
	d.Name = name
	d.Type = d.Type or ctype
	d.Seed = d.Seed or math.random(1, 1000000)
	d.Owned = true
	d.Unlocked = true
	d.Locked = false
	d.Amount = math.max(1, tonumber(d.Amount) or 1)
	d.Count = math.max(1, tonumber(d.Count) or 1)
	local eid = toenum(name)
	if eid then d.Enum = eid d.ObjectID = d.ObjectID or eid end
	if inv ~= nil then d.Inverted = inv end
	if favonly ~= nil then d.OnlyUseFavorites = favonly end
	return d
end

local finv = {}
local function rebuildinv()
	table.clear(finv)
	for _, cos in equip do
		for _, cd in cos do
			if cd and cd.Name and not banned(cd.Name) then
				finv[cd.Name] = cd
			end
		end
	end
end

rebuildinv()

local oget = dctrl.Get
dctrl.Get = function(self, key)
	local data = oget(self, key)
	if key == "CosmeticInventory" then
		local proxy = {}
		if data then for k, v in pairs(data) do if not banned(k) then proxy[k] = v end end end
		if flags.unlock_all then
			for name, cdata in pairs(coss) do
				if not banned(name) and proxy[name] == nil then
					proxy[name] = clonecos(name, cdata.Type) or {
						Name = name,
						Type = cdata.Type,
						Owned = true,
						Unlocked = true,
						Amount = 1,
						Count = 1
					}
				end
			end
		end
		for name, cosmetic in pairs(finv) do
			proxy[name] = cosmetic
		end
		return proxy
	end
	if key == "WeaponInventory" then
		local proxy = {}
		if data then for k, v in pairs(data) do proxy[k] = v end end
		if flags.unlock_all and ilib and ilib.Items then
			for wname, _ in pairs(ilib.Items) do
				if not banned(wname) and proxy[wname] == nil then
					proxy[wname] = { Name = wname, Owned = true, Unlocked = true }
				end
			end
		end
		return proxy
	end
	if key == "FavoritedCosmetics" then
		local res = data and table.clone(data) or {}
		for wep, fv in pairs(favs) do
			local slot = res[wep] or {}
			res[wep] = slot
			for name, isfav in pairs(fv) do
				if not banned(name) then slot[name] = isfav end
			end
		end
		return res
	end
	return data
end

-- Hook CurrentData.Data to spoof in-game inventory UI (Armory / Customize)
local function hookCurrentData()
	pcall(function()
		if not dctrl or not dctrl.CurrentData then return end
		local cdata = dctrl.CurrentData
		if not cdata.Data then return end
		local realData = cdata.Data
		if getmetatable(realData) and getmetatable(realData).__isHooked then return end

		cdata.Data = setmetatable({}, {
			__isHooked = true,
			__index = function(_, k)
				if k == "CosmeticInventory" then
					return dctrl:Get("CosmeticInventory")
				elseif k == "WeaponInventory" then
					return dctrl:Get("WeaponInventory")
				end
				return realData[k]
			end,
			__newindex = function(_, k, v)
				realData[k] = v
			end
		})
	end)
end
hookCurrentData()

shared.SyncUnlockAll = function(enabled)
	pcall(function()
		hookCurrentData()
		saferep("CosmeticInventory")
		saferep("WeaponInventory")
		rebuildinv()
		if shared.MeowCosmeticChanger and shared.MeowCosmeticChanger.Refresh then
			shared.MeowCosmeticChanger.Refresh()
		end
		pcall(function()
			local Pages = require(lps.Modules.Pages)
			if Pages and Pages.PageSystem then
				pcall(function() Pages.PageSystem:RefreshPage() end)
				pcall(function() Pages.PageSystem:OpenPage("Customize") end)
			end
		end)
	end)
end

local ogetwep = dctrl.GetWeaponData
dctrl.GetWeaponData = function(self, wname)
	local data = ogetwep(self, wname)
	if not data then return nil end
	local merged = table.clone(data)
	merged.Name = wname
	local weq = equip[wname]
	if weq then for ct, cd in weq do merged[ct] = cd end end
	return merged
end

local function saferep(key)
	pcall(function()
		if not cdata and dctrl.CurrentData then cdata = dctrl.CurrentData end
		if cdata then cdata:Replicate(key) end
	end)
end

local fctrl, wrapController
pcall(function() fctrl = require(ctrls:WaitForChild("FighterController", 1)) end)
pcall(function() wrapController = require(ctrls:WaitForChild("WrapController", 1)) end)
local replicatedClass
pcall(function()
	local identity = getthreadidentity and getthreadidentity()
	if setthreadidentity then pcall(function() return setthreadidentity(2) end) end
	local ok, result = pcall(function() return require(reps.Modules.ReplicatedClass) end)
	if identity and setthreadidentity then pcall(function() return setthreadidentity(identity) end) end
	if ok then replicatedClass = result end
end)
local charmAssets, wrapPreviewAsset, wrapTextureAssets
pcall(function()
	charmAssets = lps.Assets:WaitForChild("Charms", 1)
	wrapPreviewAsset = lps.Assets:WaitForChild("Misc", 1):WaitForChild("Wrap", 1)
	wrapTextureAssets = lps.Assets:WaitForChild("WrapTextures", 1)
end)

local function resolveViewModelName(weapon, cosmetics)
	local skin = cosmetics and cosmetics.Skin
	local skinName = skin and (skin.ViewModelName or skin.Name)
	return skinName or weapon
end

local function resolveViewModelSourceName(weapon, cosmetics)
	local skin = cosmetics and cosmetics.Skin
	return skin and (skin.SourceViewModelName or skin.ViewModelName or skin.Name) or weapon
end

local virtualViewModelClassOverrides = {
	[KNIFE_CUSTOM_SKIN] = "Knife",
	[REAVER_KNIFE_CUSTOM_SKIN] = "Knife",
	[DAGGERS_CUSTOM_SKIN] = "Keynais",
	[SNIPER_CUSTOM_SKIN] = "Keyper",
	["Operator"] = "Sniper",
	[RPG_CUSTOM_SKIN] = "Nuke Launcher",
	[FISTS_CUSTOM_SKIN] = "Fists",
		[BOW_CUSTOM_SKIN] = "Frostbite Bow",
		[ASSAULT_RIFLE_CUSTOM_SKIN] = "AK-47",
		["Grenade (Custom Skin)"] = "Elixir",
		["Grenade Raze"] = "Glorious Grenade",
		["sky"] = "Shining Star",
	["Molotov (Custom Skin)"] = "Elixir",
	["Satchel (Custom Skin)"] = "Elixir",
	["Smoke Grenade (Custom Skin)"] = "Elixir",
	["Warpstone (Custom Skin)"] = "Elixir",
	[SATCHEL_CUSTOM_SKIN] = "BaseSatchel",
	[DICE_TRIPMINE_SKIN] = "SubspaceTripmine",
	[SPIKE_TRIPMINE_SKIN] = "SubspaceTripmine"
}

local function resolveViewModelClassName(_, cosmetics, resolvedName)
	return (resolvedName and virtualViewModelClassOverrides[resolvedName]) or resolvedName
end

local resolveViewModelClass
local clientViewModelClass
local clientViewModelBaseNew
local constructingVirtualViewModelClass = false

local function getewep()
	if not fctrl then return nil end
	local fighter = fctrl:GetFighter(lp)
	if not fighter or not fighter.Items then return nil end
	for _, item in fighter.Items do
		if item.IsEquipped then return item.Name end
	end
	return nil
end

if hookfunction then
	local rems = reps:FindFirstChild("Remotes")
	local drems = rems and rems:FindFirstChild("Data")
	local eqrem = drems and drems:FindFirstChild("EquipCosmetic")
	local favrem = drems and drems:FindFirstChild("FavoriteCosmetic")
	local rrems = rems and rems:FindFirstChild("Replication")
	local frems = rrems and rrems:FindFirstChild("Fighter")
	local uirem = frems and frems:FindFirstChild("UseItem")

	if eqrem then
		local oldFireServer
		oldFireServer = hookfunction(eqrem.FireServer, newcclosure(function(self, ...)
			local args = { ... }

			if uirem and self == uirem and fctrl then
				pcall(function()
					local fighter = fctrl:GetFighter(lp)
					if fighter and fighter.Items then
						local oid = args[1]
						for _, item in fighter.Items do
							if item:Get("ObjectID") == oid then
								lwep = item.Name
								break
							end
						end
					end
				end)
			end

			if self == eqrem then
				local wname, ctype, cname, opts = args[1], args[2], args[3], args[4] or {}
				if not cname or cname == "None" or cname == "" then
					equip[wname] = equip[wname] or {}
					equip[wname][ctype] = nil
					if not next(equip[wname]) then equip[wname] = nil end
					rebuildinv()
					task.defer(function()
						saferep("WeaponInventory")
					end)
					return oldFireServer(self, ...)
				end
				if banned(cname) then return oldFireServer(self, ...) end
				local rdata = oget(dctrl, "CosmeticInventory")
				if rdata and type(rdata[cname]) ~= "boolean" and rdata[cname] ~= nil then
					return oldFireServer(self, ...)
				end
				equip[wname] = equip[wname] or {}
				local cloned = clonecos(cname, ctype, opts.IsInverted, opts.OnlyUseFavorites)
				if cloned then equip[wname][ctype] = cloned end
				if ctype == "Finisher" then fcache[wname] = cname end
				rebuildinv()
				task.defer(function()
					saferep("WeaponInventory")
				end)
				return
			end

			if self == favrem then
				local fwep, fname, fstate = args[1], args[2], args[3]
				if not fname or fname == "None" or fname == "" then return oldFireServer(self, ...) end
				if banned(fname) then return oldFireServer(self, ...) end
				favs[fwep] = favs[fwep] or {}
				favs[fwep][fname] = fstate or nil
				task.spawn(saferep, "FavoritedCosmetics")
				return
			end

			return oldFireServer(self, ...)
		end))
	end
end

local citem
pcall(function() citem = require(lps.Modules.ClientReplicatedClasses.ClientFighter.ClientItem) end)

local function applyLiveFistsMeshProfile(wname, viewModel)
	if wname ~= "Fists" then return end
	local skin = equip[wname] and equip[wname].Skin
	local skinName = skin and (skin.ViewModelName or skin.Name)
	local profile = skinName and FISTS_MESH_SKIN_OVERRIDES[skinName]
	if not profile then return end

	task.spawn(function()
		for _ = 1, 30 do
			local model
			if typeof(viewModel) == "Instance" then
				model = viewModel
			elseif type(viewModel) == "table" then
				model = viewModel.Model or viewModel.ItemModel
			end
			if typeof(model) == "Instance" then
				if applyFistsMeshProfile(model, profile) then
					return
				end
			end
			task.wait()
		end
	end)
end

if citem and citem._CreateViewModel then
	local ocvm = citem._CreateViewModel
	citem._CreateViewModel = function(self, vmref)
		local wname = self.Name
		local wplr = self.ClientFighter and self.ClientFighter.Player
		cwep = (wplr == lp) and wname or nil
		local directClass
		if wplr == lp and equip[wname] and vmref then
			local cos = equip[wname]
			local dk = self:ToEnum("Data")
			local data = vmref[dk] or vmref.Data or {}
			if data then
				if vmref[dk] ~= nil or vmref.Data == nil then
					vmref[dk] = data
					vmref.Data = nil
				else
					vmref.Data = data
				end
				local resolvedName = resolveViewModelName(wname, cos)
				local className = resolveViewModelClassName(wname, cos, resolvedName)
				if cos.Skin then
					data[self:ToEnum("Skin")] = cos.Skin
				end
				data[self:ToEnum("Name")] = resolvedName
				if cos.Wrap then
					data[self:ToEnum("Wrap")] = cos.Wrap
				end
				if cos.Charm then
					data[self:ToEnum("Charm")] = cos.Charm
				end
				data.Skin = nil
				data.Name = nil
				data.Wrap = nil
				data.Charm = nil
				if className ~= resolvedName and resolveViewModelClass then
					directClass = resolveViewModelClass(className)
				end
			end
		end
		if directClass and directClass ~= clientViewModelClass and directClass.new then
			local identity = getthreadidentity and getthreadidentity() or 8
			constructingVirtualViewModelClass = true
			local ok, res = pcall(function()
				if setthreadidentity then pcall(function() return setthreadidentity(2) end) end
				return directClass.new(vmref, self)
			end)
			constructingVirtualViewModelClass = false
			if setthreadidentity then pcall(function() return setthreadidentity(identity) end) end
			cwep = nil
			if ok then
				applyLiveFistsMeshProfile(wname, res)
				return res
			end
		end
		local res = ocvm(self, vmref)
		cwep = nil
		applyLiveFistsMeshProfile(wname, res)
		return res
	end
end

local vmmod = lps.Modules.ClientReplicatedClasses.ClientFighter.ClientItem:FindFirstChild("ClientViewModel")
if vmmod then
	local cvm = require(vmmod)
	clientViewModelClass = cvm
	if cvm.GetWrap then
		local ogw = cvm.GetWrap
		cvm.GetWrap = function(self)
			local ci = self.ClientItem
			local wname = ci and ci.Name
			local wplr = ci and ci.ClientFighter and ci.ClientFighter.Player
			local weq = wname and wplr == lp and equip[wname]
			return (weq and weq.Wrap) or ogw(self)
		end
	end
	if cvm._UpdateWrap and wrapController then
		local oldUpdateWrap = cvm._UpdateWrap
		local function isCustomTripmineViewModel(self)
			if not self then return false end
			if TRIPMINE_MESH_SKIN_OVERRIDES[self.Name] then
				return true
			end
			local ci = self.ClientItem
			local weapon = ci and ci.Name
			local skin = weapon and equip[weapon] and equip[weapon].Skin
			local skinName = skin and (skin.ViewModelName or skin.Name)
			return weapon == "Subspace Tripmine" and TRIPMINE_MESH_SKIN_OVERRIDES[skinName] ~= nil
		end
		local function collectCustomTripmineWrapTargets(model)
			local targets = {}
			for _, descendant in ipairs(model:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant:GetAttribute("__MeowCustomTripmineMeshPart") then
					if descendant:GetAttribute("WrapGroup") == nil then
						descendant:SetAttribute("WrapGroup", 1)
					end
					descendant:SetAttribute("IgnoreTransparency", true)
					pcall(function() descendant:AddTag("Wrappable") end)
					pcall(function() collectionService:AddTag(descendant, "Wrappable") end)
					table.insert(targets, descendant)
				end
			end
			return targets
		end
		cvm._UpdateWrap = function(self, ...)
			if isCustomTripmineViewModel(self) and self.Model then
				local targets = collectCustomTripmineWrapTargets(self.Model)
				if #targets > 0 then
					local wrap = self.GetWrap and self:GetWrap() or nil
					if self._original_wrap_properties then
						pcall(function() return wrapController:ResetWrap(self._original_wrap_properties) end)
						self._original_wrap_properties = nil
					end
					if self.__MeowCustomTripmineWrapProperties then
						pcall(function() return wrapController:ResetWrap(self.__MeowCustomTripmineWrapProperties) end)
						self.__MeowCustomTripmineWrapProperties = nil
					end
					if wrap then
						self.__MeowCustomTripmineWrapProperties = wrapController:RecordOriginalWrapProperties(targets)
						wrapController:ApplyWrap(self.__MeowCustomTripmineWrapProperties, wrap, true)
					end
					if self._UpdateLocalTransparencyModifiers then
						pcall(function() return self:_UpdateLocalTransparencyModifiers() end)
					end
					return
				end
			end
			return oldUpdateWrap(self, ...)
		end
	end
	local onew = cvm.new
	clientViewModelBaseNew = onew
	cvm.new = function(rdata, cliitm)
		if constructingVirtualViewModelClass then
			return onew(rdata, cliitm)
		end
		local wplr = cliitm.ClientFighter and cliitm.ClientFighter.Player
		local wname = cwep or cliitm.Name
		local className = wname
		if wplr == lp and equip[wname] then
			local rcls = require(reps.Modules.ReplicatedClass)
			local dk = rcls:ToEnum("Data")
			local slot = rdata[dk] or rdata.Data or {}
			if rdata[dk] ~= nil or rdata.Data == nil then
				rdata[dk] = slot
				rdata.Data = nil
			else
				rdata.Data = slot
			end
			local cos = equip[wname]
			local resolvedName = resolveViewModelName(wname, cos)
			className = resolveViewModelClassName(wname, cos, resolvedName)
			if cos.Skin then
				slot[rcls:ToEnum("Skin")] = cos.Skin
			end
			slot[rcls:ToEnum("Name")] = resolvedName
			if cos.Wrap then
				slot[rcls:ToEnum("Wrap")] = cos.Wrap
			end
			if cos.Charm then
				slot[rcls:ToEnum("Charm")] = cos.Charm
			end
			slot.Skin = nil
			slot.Name = nil
			slot.Wrap = nil
			slot.Charm = nil
		end
		local targetNew = onew
		local targetClass = className ~= wname and resolveViewModelClass and resolveViewModelClass(className)
		if targetClass and targetClass ~= clientViewModelClass and targetClass.new then
			targetNew = targetClass.new
		end
		constructingVirtualViewModelClass = targetNew ~= onew
		local ok, res = pcall(function() return targetNew(rdata, cliitm) end)
		constructingVirtualViewModelClass = false
		if not ok and wplr == lp and equip[wname] and equip[wname].Skin then
			local rcls = require(reps.Modules.ReplicatedClass)
			local dk = rcls:ToEnum("Data")
			local slot = rdata[dk] or rdata.Data or {}
			rdata[dk] = slot
			rdata.Data = nil
			slot[rcls:ToEnum("Name")] = wname
			slot.Name = nil
			ok, res = pcall(function() return onew(rdata, cliitm) end)
		end
		if not ok then error(res) end
		if wplr == lp and equip[wname] and res then
			for _, method in ipairs({"_UpdateWrap", "UpdateWrap", "_UpdateCharm", "UpdateCharm", "_UpdateCosmetics", "UpdateCosmetics"}) do
				if res[method] then
					pcall(function() return res[method](res) end)
				end
			end
			applyLiveFistsMeshProfile(wname, res)
		end
		return res
	end
end

local viewModelClassCache = {}
local function normalizeViewModelName(name)
	return tostring(name or ""):gsub("[%W_]+", ""):lower()
end

resolveViewModelClass = function(name)
	if not clientViewModelClass then return nil end
	local key = normalizeViewModelName(name)
	if viewModelClassCache[key] ~= nil then
		return viewModelClassCache[key] or clientViewModelClass
	end
	local targetClass = clientViewModelClass
	local vmFolder = lps.Modules:FindFirstChild("ViewModels")
	if vmFolder then
		for _, module in pairs(vmFolder:GetDescendants()) do
			if module:IsA("ModuleScript") and normalizeViewModelName(module.Name) == key then
				local ok, customClass = pcall(function() return require(module) end)
				if ok and type(customClass) == "table" and type(customClass.new) == "function" then
					targetClass = customClass
				end
				break
			end
		end
	end
	viewModelClassCache[key] = targetClass
	return targetClass
end

local function getLocalItem(weapon)
	local fighter = fctrl and fctrl:GetFighter(lp)
	for _, item in pairs(fighter and fighter.Items or {}) do
		if item.Name == weapon then
			return item
		end
	end
end

local function getWorldSkinName(weapon)
	local skin = equip[weapon] and equip[weapon].Skin
	return skin and (skin.WorldViewModelName or skin.SourceViewModelName or skin.ViewModelName or skin.Name)
end

local function getEquippedWeaponWrap(weapon)
	local item = getLocalItem(weapon)
	if item and item.GetWrap then
		local ok, wrap = pcall(function() return item:GetWrap() end)
		if ok then
			return wrap
		end
	end
	return equip[weapon] and equip[weapon].Wrap
end

local function isInsideWorkspaceViewModels(inst)
	local viewModels = workspace:FindFirstChild("ViewModels")
	return viewModels and inst:IsDescendantOf(viewModels)
end

local function isRpgRazeEquipped()
	return getWorldSkinName("RPG") == RPG_CUSTOM_SKIN
end

local function tryApplyRpgProjectileSkin(inst)
	local profile = RPG_MESH_SKIN_OVERRIDES[RPG_CUSTOM_SKIN]
	if not (profile and isRpgRazeEquipped() and typeof(inst) == "Instance") then return end
	if isInsideWorkspaceViewModels(inst) then return end
	if inst:GetAttribute("__MeowRpgProjectileSkinChecked") then return end

	local shouldApply = false
	if inst:IsA("MeshPart") or inst:IsA("SpecialMesh") then
		shouldApply = meshMatchesAnyAssetId(inst, profile.RocketMeshIds) or meshMatchesAnyAssetId(inst, profile.JuggleMeshIds)
	elseif inst:IsA("Model") then
		shouldApply = namePathContains(inst, "rocket") or namePathContains(inst, "projectile")
	end
	if not shouldApply then return end

	inst:SetAttribute("__MeowRpgProjectileSkinChecked", true)
	applyRpgMeshProfile(inst, profile, {
		ShowRocket = true,
		ForceRocket = true
	})
end

local function installRpgProjectileSkinHook()
	local env = getgenv and getgenv() or _G
	local state = env.__MeowRpgProjectileSkinHookState or {}
	env.__MeowRpgProjectileSkinHookState = state
	local version = 2
	if state.Version == version and state.Connection then return end
	if state.Connection then
		pcall(function() state.Connection:Disconnect() end)
	end
	state.Version = version
	state.Connection = workspace.DescendantAdded:Connect(function(inst)
		task.defer(tryApplyRpgProjectileSkin, inst)
	end)
	task.defer(function()
		for _, inst in ipairs(workspace:GetDescendants()) do
			tryApplyRpgProjectileSkin(inst)
		end
	end)
end

local function disableRpgProjectileSkinHook()
	local env = getgenv and getgenv() or _G
	local state = env.__MeowRpgProjectileSkinHookState
	if state and state.Connection then
		pcall(function() state.Connection:Disconnect() end)
	end
	env.__MeowRpgProjectileSkinHookState = {
		Version = 3,
		Connection = nil
	}
end

local function ensurePlacedTripmineWrapTargets(visual)
	if typeof(visual) ~= "Instance" then return end
	for _, descendant in ipairs(visual:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant:GetAttribute("__MeowCustomTripmineMeshPart") then
			if descendant:GetAttribute("WrapGroup") == nil then
				descendant:SetAttribute("WrapGroup", 1)
			end
			descendant:SetAttribute("IgnoreTransparency", true)
			pcall(function() descendant:AddTag("Wrappable") end)
			pcall(function() collectionService:AddTag(descendant, "Wrappable") end)
		end
	end
end

local function applyPlacedTripmineWrap(visual)
	if not wrapController or typeof(visual) ~= "Instance" then return end
	ensurePlacedTripmineWrapTargets(visual)
	local wrap = getEquippedWeaponWrap("Subspace Tripmine")
	pcall(function()
		local originalWrapProperties = wrapController:RecordOriginalWrapProperties(visual)
		wrapController:ApplyWrap(originalWrapProperties, wrap, true)
	end)
end

local function isLocalPlacedObject(object, weapon)
	local userId = object:GetAttribute("PlacedByUserID")
		or object:GetAttribute("ThrownByUserID")
		or object:GetAttribute("OwnerUserID")
	if userId ~= nil then
		return tonumber(userId) == lp.UserId
	end

	local objectId = object:GetAttribute("ObjectID")
	local item = getLocalItem(weapon)
	return objectId ~= nil and item and item.Get and item:Get("ObjectID") == objectId
end

local function isInsidePlacedSkinVisual(inst)
	local current = inst
	while current do
		if current.Name == "__MeowPlacedSkin" or current:GetAttribute("__MeowPlacedSkin") then
			return true
		end
		current = current.Parent
	end
	return false
end

local function hideOriginalTripmineVisual(object)
	if typeof(object) ~= "Instance" then return end

	local function hide(inst)
		if isInsidePlacedSkinVisual(inst) then return end
		if inst:IsA("BasePart") then
			inst.Transparency = 1
			inst.LocalTransparencyModifier = 1
		elseif inst:IsA("Decal") or inst:IsA("Texture") then
			inst.Transparency = 1
		elseif inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") then
			inst.Enabled = false
		end
	end

	for _, descendant in ipairs(object:GetDescendants()) do
		hide(descendant)
	end

	if not object:GetAttribute("__MeowHideOriginalTripmineHook") then
		object:SetAttribute("__MeowHideOriginalTripmineHook", true)
		local connection
		connection = object.DescendantAdded:Connect(function(descendant)
			task.defer(hide, descendant)
		end)
		task.delay(8, function()
			if connection then
				connection:Disconnect()
			end
		end)
	end

	if not object:GetAttribute("__MeowHideOriginalTripmineLoop") then
		object:SetAttribute("__MeowHideOriginalTripmineLoop", true)
		task.spawn(function()
			for _ = 1, 80 do
				if not object.Parent then break end
				for _, descendant in ipairs(object:GetDescendants()) do
					hide(descendant)
				end
				task.wait(0.1)
			end
			if object.Parent then
				object:SetAttribute("__MeowHideOriginalTripmineLoop", nil)
			end
		end)
	end
end

local function prunePlacedTripmineVisualToCustomMesh(visual)
	if typeof(visual) ~= "Instance" then return end
	local primaryPart
	for _, descendant in ipairs(visual:GetDescendants()) do
		if descendant:IsA("BasePart") then
			if descendant:GetAttribute("__MeowCustomTripmineMeshPart") then
				primaryPart = primaryPart or descendant
			else
				descendant:Destroy()
			end
		end
	end
	if visual:IsA("Model") and primaryPart then
		visual.PrimaryPart = primaryPart
	end
end

local function isInsideCustomTripmineMeshPart(inst)
	local current = inst
	while current do
		if current:IsA("BasePart") and current:GetAttribute("__MeowCustomTripmineMeshPart") then
			return true
		end
		current = current.Parent
	end
	return false
end

local function forcePlacedSkinVisualVisible(visual)
	if typeof(visual) ~= "Instance" then return end

	local function show(inst)
		if inst:IsA("BasePart") and inst:GetAttribute("__MeowCustomTripmineMeshPart") then
			inst.Transparency = 0
			inst.LocalTransparencyModifier = 0
		elseif (inst:IsA("Decal") or inst:IsA("Texture")) and isInsideCustomTripmineMeshPart(inst) then
			inst.Transparency = 0
		end
	end

	for _, descendant in ipairs(visual:GetDescendants()) do
		show(descendant)
	end

	if not visual:GetAttribute("__MeowShowPlacedSkinLoop") then
		visual:SetAttribute("__MeowShowPlacedSkinLoop", true)
		local connection
		connection = visual.DescendantAdded:Connect(function(descendant)
			task.defer(show, descendant)
		end)
		task.spawn(function()
			for _ = 1, 100 do
				if not visual.Parent then break end
				for _, descendant in ipairs(visual:GetDescendants()) do
					show(descendant)
				end
				task.wait(0.1)
			end
			if connection then
				connection:Disconnect()
			end
			if visual.Parent then
				visual:SetAttribute("__MeowShowPlacedSkinLoop", nil)
			end
		end)
	end
end

local function pivotPlacedTripmineVisual(visual, hitbox, profile)
	if not (visual and visual:IsA("Model") and hitbox and hitbox:IsA("BasePart")) then return end
	local boundsCFrame, boundsSize = visual:GetBoundingBox()
	local centerOffset = visual:GetPivot():ToObjectSpace(boundsCFrame)
	local groundOffset = profile and profile.WorldGroundOffset or 0
	local targetCenterOffsetY = (-hitbox.Size.Y * 0.5) + (boundsSize.Y * 0.5) + groundOffset
	local targetBoundsCFrame = hitbox.CFrame * CFrame.new(0, targetCenterOffsetY, 0)
	visual:PivotTo(targetBoundsCFrame * centerOffset:Inverse())
end

local function installPlacedCosmeticHooks()
	local components = lps.Modules:FindFirstChild("GameComponents")
	if not components then return end

	pcall(function()
		local jumpPads = require(components:WaitForChild("JumpPads", 1))
		if jumpPads.__MeowSkinHook then return end
		jumpPads.__MeowSkinHook = true
		local oldObjectAdded = jumpPads._ObjectAdded
		jumpPads._ObjectAdded = function(self, object)
			local skinName = getWorldSkinName("Jump Pad")
			if skinName and isLocalPlacedObject(object, "Jump Pad") then
				object:SetAttribute("ViewModelName", skinName)
			end
			return oldObjectAdded(self, object)
		end
	end)

	pcall(function()
		local tripmines = require(components:WaitForChild("SubspaceTripmines", 1))
		if tripmines.__MeowSkinHook then return end
		tripmines.__MeowSkinHook = true
		local oldObjectAdded = tripmines._ObjectAdded
		tripmines._ObjectAdded = function(self, object)
			local skinName = getWorldSkinName("Subspace Tripmine")
			local placedSkinName = skinName == "RNG Dice" and DICE_TRIPMINE_SKIN or skinName
			local meshProfile = TRIPMINE_MESH_SKIN_OVERRIDES[placedSkinName]
			if meshProfile and isLocalPlacedObject(object, "Subspace Tripmine") then
				task.defer(function()
					if not object.Parent or object:FindFirstChild("__MeowPlacedSkin") then return end
					hideOriginalTripmineVisual(object)

					local throwables = lps.Assets:FindFirstChild("Throwables")
					local viewModels = lps.Assets:FindFirstChild("ViewModels")
					local sourceName = meshProfile.BaseAssetName or "Subspace Tripmine"
					local source = (throwables and findDescendantByName(throwables, sourceName)) or (viewModels and findDescendantByName(viewModels, sourceName))
					local hitbox = object:FindFirstChild("Hitbox", true)
					if not source or not hitbox or not hitbox:IsA("BasePart") then return end

					local visual = source:Clone()
					if not applyTripmineMeshProfile(visual, meshProfile, true) then
						visual:Destroy()
						return
					end
					prunePlacedTripmineVisualToCustomMesh(visual)
					if visual:IsA("BasePart") then
						local model = Instance.new("Model")
						model.Name = visual.Name
						visual.Parent = model
						model.PrimaryPart = visual
						visual = model
					end
					if not visual:IsA("Model") then return end
					for _, descendant in pairs(visual:GetDescendants()) do
						if descendant.Name == "_right_arm" or descendant.Name == "_left_arm" or descendant.Name == "_fake" then
							descendant:Destroy()
						end
					end
					visual.Name = "__MeowPlacedSkin"
					visual:SetAttribute("__MeowPlacedSkin", true)
					visual.Parent = object
					hideOriginalTripmineVisual(object)
					pivotPlacedTripmineVisual(visual, hitbox, meshProfile)
					forcePlacedSkinVisualVisible(visual)
					for _, part in pairs(visual:GetDescendants()) do
						if part:IsA("BasePart") then
							part.Anchored = false
							part.CanCollide = false
							part.CanTouch = false
							part.CanQuery = false
							part.Massless = true
							local weld = Instance.new("WeldConstraint")
							weld.Part0 = hitbox
							weld.Part1 = part
							weld.Parent = part
						end
					end
					applyPlacedTripmineWrap(visual)
					forcePlacedSkinVisualVisible(visual)
				end)
			end
			return oldObjectAdded(self, object)
		end
	end)

	pcall(function()
		local fireHitboxes = require(components:WaitForChild("FireHitboxes", 1))
		local fireAssets = lps.Assets:WaitForChild("Misc", 1):WaitForChild("FireHitboxes", 1)
		if not fireAssets:FindFirstChild("Elixir") then
			local elixirEffect = lps.Assets.Misc:FindFirstChild("ElixirExplosionEffect")
			local defaultFire = fireAssets:FindFirstChild("Default")
			if elixirEffect and defaultFire then
				local elixirFire = defaultFire:Clone()
				elixirFire.Name = "Elixir"
				for _, effect in pairs(elixirFire:GetDescendants()) do
					if effect:IsA("ParticleEmitter") or effect:IsA("Trail") or effect:IsA("Beam") then
						effect:Destroy()
					end
				end
				local primary = elixirFire:FindFirstChild("Primary")
				local attachment = elixirEffect:FindFirstChild("Attachment")
				if primary and attachment then
					attachment:Clone().Parent = primary
				end
				elixirFire.Parent = fireAssets
			end
		end

		local collectionService = game:GetService("CollectionService")
		local function replaceFireVisual(object)
			local skinName = getWorldSkinName("Molotov")
			if not skinName or not isLocalPlacedObject(object, "Molotov") then return end
			object:SetAttribute("ViewModelName", skinName)
			task.spawn(function()
				local entry
				for _ = 1, 20 do
					entry = fireHitboxes._fire_hitboxes and fireHitboxes._fire_hitboxes[object]
					if entry and entry.Visual then break end
					task.wait()
				end
				if not entry or not entry.Visual or not object.Parent then return end
				local source = fireAssets:FindFirstChild(skinName) or fireAssets:FindFirstChild("Default")
				if not source then return end

				local visual = source:Clone()
				visual.Name = skinName
				visual.PrimaryPart = visual:FindFirstChild("Primary")
				if not visual.PrimaryPart then return end
				visual.PrimaryPart.Size = object.Size
				visual:PivotTo(object.CFrame)
				visual.Parent = workspace
				for _, sound in ipairs({entry.Sound1, entry.Sound2}) do
					if sound then sound.Parent = visual.PrimaryPart end
				end
				local oldVisual = entry.Visual
				entry.Visual = visual
				oldVisual:Destroy()
			end)
		end

		collectionService:GetInstanceAddedSignal("FireHitbox"):Connect(replaceFireVisual)
		for _, object in pairs(collectionService:GetTagged("FireHitbox")) do
			task.defer(replaceFireVisual, object)
		end
	end)

	pcall(function()
		local smokeModule = lps.Modules:FindFirstChild("SmokeCloud")
		if not smokeModule then return end
		local smokeCloud = require(smokeModule)
		if smokeCloud.__MeowSkinHook or type(smokeCloud.new) ~= "function" then return end
		smokeCloud.__MeowSkinHook = true

		local oldNew = smokeCloud.new
		smokeCloud.new = function(...)
			local args = { ... }
			local cloud = oldNew(...)
			task.defer(function()
				local skinName = getWorldSkinName("Smoke Grenade")
				if skinName ~= "Elixir" or type(cloud) ~= "table" then return end

				local ownerObject
				for _, value in ipairs(args) do
					if typeof(value) == "Instance" and isLocalPlacedObject(value, "Smoke Grenade") then
						ownerObject = value
						break
					end
				end

				local model = cloud.Model
				if not ownerObject then
					for _, value in pairs(cloud) do
						if typeof(value) == "Instance" and isLocalPlacedObject(value, "Smoke Grenade") then
							ownerObject = value
							break
						end
					end
				end
				if not ownerObject and typeof(model) == "Instance" and isLocalPlacedObject(model, "Smoke Grenade") then
					ownerObject = model
				end
				if not ownerObject then
					local item = getLocalItem("Smoke Grenade")
					local localObjectId = item and item.Get and item:Get("ObjectID")
					local cloudObjectId = rawget(cloud, "ObjectID") or rawget(cloud, "_object_id")
					if localObjectId ~= nil and cloudObjectId == localObjectId then
						ownerObject = model
					end
				end
				if not ownerObject or typeof(model) ~= "Instance" or not model.Parent then return end
				if model:FindFirstChild("__MeowSmokeSkin") then return end

				for _, descendant in pairs(model:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.LocalTransparencyModifier = 1
					end
				end

				local throwables = lps.Assets:FindFirstChild("Throwables")
				local source = throwables and throwables:FindFirstChild(skinName)
				if not source then return end

				local visual = source:Clone()
				visual.Name = "__MeowSmokeSkin"
				local anchor = model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart", true)
				if not anchor then
					anchor = Instance.new("Part")
					anchor.Name = "__MeowSmokeAnchor"
					anchor.Size = Vector3.new(0.1, 0.1, 0.1)
					anchor.Transparency = 1
					anchor.Anchored = true
					anchor.CanCollide = false
					anchor.CanTouch = false
					anchor.CanQuery = false
					anchor.CFrame = model:IsA("Model") and model:GetPivot() or CFrame.new()
					anchor.Parent = model
				end

				visual.Parent = model
				visual:PivotTo(anchor.CFrame)
				for _, part in pairs(visual:GetDescendants()) do
					if part:IsA("BasePart") then
						part.Anchored = false
						part.CanCollide = false
						part.CanTouch = false
						part.CanQuery = false
						part.Massless = true
						local weld = Instance.new("WeldConstraint")
						weld.Part0 = anchor
						weld.Part1 = part
						weld.Parent = part
					end
				end
			end)
			return cloud
		end
	end)
end

disableRpgProjectileSkinHook()
installPlacedCosmeticHooks()

local function isValidViewModel(viewModel)
	return type(viewModel) == "table"
		and viewModel._destroyed ~= true
		and typeof(viewModel.Model) == "Instance"
		and typeof(viewModel.ItemModel) == "Instance"
end

local ogvi = ilib.GetViewModelImageFromWeaponData
ilib.GetViewModelImageFromWeaponData = function(self, wdata, hires)
	if not wdata then return ogvi(self, wdata, hires) end
	local wname = wdata.Name
	local weq = equip[wname]
	if weq and weq.Skin then
		local skinViewModelName = weq.Skin.ViewModelName or weq.Skin.Name
		local skinSourceName = weq.Skin.SourceViewModelName or skinViewModelName
		local sinfo = self.ViewModels[skinViewModelName] or self.ViewModels[skinSourceName]
		if sinfo then return sinfo[hires and "ImageHighResolution" or "Image"] or sinfo.Image end
		return weq.Skin[hires and "ImageHighResolution" or "Image"] or weq.Skin.Image or ""
	end
	return ogvi(self, wdata, hires)
end

pcall(function()
	local vpmod = require(lps.Modules.Pages.ViewProfile)
	if vpmod and vpmod.Fetch then
		local ofetch = vpmod.Fetch
		vpmod.Fetch = function(self, tplr)
			vprof = tplr
			return ofetch(self, tplr)
		end
	end
end)

local cent
pcall(function() cent = require(lps.Modules.ClientReplicatedClasses.ClientEntity) end)

if cent and cent._PlayFinisher then
	local ofin = cent._PlayFinisher
	cent._PlayFinisher = function(self, fname, ...)
		local ewep = getewep()
		local tfin = ewep and (fcache[ewep] or (equip[ewep] and equip[ewep].Finisher and equip[ewep].Finisher.Name))
		return ofin(self, tfin or fname, ...)
	end
end

rebuildinv()

for wname, wdata in equip do
	if wdata.Finisher and wdata.Finisher.Name then
		fcache[wname] = wdata.Finisher.Name
	end
end

local cosmeticGuiState = {
	Wanted = false,
	Gui = nil,
	WeaponSearch = "",
	CosmeticSearch = "",
	Mode = "Skin",
	SelectedWeapon = nil,
	SelectedCosmetic = nil,
	Weapons = {},
	Cosmetics = {},
	DisabledWeapons = {},
	Columns = 6,
	TileW = 89,
	TileH = 74
}

local function displayName(name, data)
	return tostring((data and (data.DisplayName or data.Name)) or name or "")
end

-- Kicia-style image resolution for cosmetics (Skins, Wraps, Charms, Finishers)
local function getCosmeticImage(name, data)
	if not name then return "" end
	if CUSTOM_SKIN_IMAGE_OVERRIDES and CUSTOM_SKIN_IMAGE_OVERRIDES[name] then
		return CUSTOM_SKIN_IMAGE_OVERRIDES[name]
	end
	if consts and consts.COSMETIC_IMAGES and consts.COSMETIC_IMAGES[name] and consts.COSMETIC_IMAGES[name] ~= "" then
		return consts.COSMETIC_IMAGES[name]
	end
	if data and data.Image and data.Image ~= "" then
		return data.Image
	end
	if data and data.ImageHighResolution and data.ImageHighResolution ~= "" then
		return data.ImageHighResolution
	end
	if data and (data.Icon or data.Texture) then
		return data.Icon or data.Texture
	end
	if data and data.Type == "Wrap" then
		local wrapFolder = lps and lps:FindFirstChild("Assets") and lps.Assets:FindFirstChild("WrapTextures")
		local asset = wrapFolder and wrapFolder:FindFirstChild(name)
		if asset and asset:IsA("Texture") and asset.Texture ~= "" then
			return asset.Texture
		end
	end
	if data and data.Type == "Charm" then
		local charmFolder = lps and lps:FindFirstChild("Assets") and lps.Assets:FindFirstChild("Charms")
		local asset = charmFolder and charmFolder:FindFirstChild(name)
		if asset and asset:IsA("Decal") and asset.Texture ~= "" then
			return asset.Texture
		end
	end
	local typeInfo = data and data.Type and clib and clib.Types and clib.Types[data.Type]
	if typeInfo and typeInfo.Image then
		return typeInfo.Image
	end
	return "rbxassetid://89204837120267"
end

-- Kicia-style image resolution for weapons
local function getWeaponImage(wname, wdata)
	if not wname then return "" end
	wdata = wdata or (ilib and ilib.Items and ilib.Items[wname])
	if not wdata then return "rbxassetid://89204837120267" end
	if equip[wname] and equip[wname].Skin then
		local skinData = equip[wname].Skin
		local skinImg = getCosmeticImage(skinData.Name, skinData)
		if skinImg and skinImg ~= "" and skinImg ~= "rbxassetid://89204837120267" then
			return skinImg
		end
	end
	if wdata.Image and wdata.Image ~= "" then return wdata.Image end
	if wdata.ImageHighResolution and wdata.ImageHighResolution ~= "" then return wdata.ImageHighResolution end
	if wdata.Icon and wdata.Icon ~= "" then return wdata.Icon end
	if ilib and ilib.GetViewModelImageFromWeaponData then
		local ok, img = pcall(function() return ilib:GetViewModelImageFromWeaponData(wdata) end)
		if ok and img and img ~= "" then return img end
	end
	if ilib and ilib.ViewModels then
		local vmName = wdata.ViewModelName or wname
		local vm = ilib.ViewModels[vmName]
		if vm and vm.Image and vm.Image ~= "" then return vm.Image end
	end
	return "rbxassetid://89204837120267"
end

local function sortByName(list)
	table.sort(list, function(a, b)
		return tostring(a.Name):lower() < tostring(b.Name):lower()
	end)
	return list
end

local function cosmeticMatchesWeapon(data, weapon)
	if not data then return false end
	local itemName = data.ItemName or data.WeaponName or data.Weapon or data.Item
	if itemName then
		return tostring(itemName):lower() == tostring(weapon or ""):lower()
	end
	return data.Type ~= "Skin"
end

local function rebuildCosmeticLists()
	table.clear(cosmeticGuiState.Weapons)
	table.clear(cosmeticGuiState.Cosmetics)

	local weaponNames = {}
	if ilib and ilib.Items then
		for k, v in pairs(ilib.Items) do
			if k ~= "MISSING_WEAPON" and not banned(k) then
				table.insert(weaponNames, k)
			end
		end
	elseif ilib and ilib.ItemsAlphabetized then
		for _, k in ipairs(ilib.ItemsAlphabetized) do
			if not banned(k) then table.insert(weaponNames, k) end
		end
	end
	table.sort(weaponNames)

	for _, wname in ipairs(weaponNames) do
		local wdata = ilib and ilib.Items and ilib.Items[wname]
		table.insert(cosmeticGuiState.Weapons, {
			Name = wname,
			Display = wname,
			Image = getWeaponImage(wname, wdata),
			Data = wdata
		})
	end

	if not cosmeticGuiState.SelectedWeapon and cosmeticGuiState.Weapons[1] then
		cosmeticGuiState.SelectedWeapon = cosmeticGuiState.Weapons[1].Name
	end

	local mode = cosmeticGuiState.Mode
	local selectedWeapon = cosmeticGuiState.SelectedWeapon

	for name, data in pairs(coss) do
		if not banned(name) and data.Type == mode then
			if mode == "Skin" then
				if cosmeticMatchesWeapon(data, selectedWeapon) then
					table.insert(cosmeticGuiState.Cosmetics, {
						Name = name,
						Display = displayName(name, data),
						Image = getCosmeticImage(name, data),
						Data = data
					})
				end
			else
				table.insert(cosmeticGuiState.Cosmetics, {
					Name = name,
					Display = displayName(name, data),
					Image = getCosmeticImage(name, data),
					Data = data
				})
			end
		end
	end

	sortByName(cosmeticGuiState.Cosmetics)
end

local function forceCosmeticUpdate(weapon, ctype)
	task.spawn(function()
		saferep("CosmeticInventory")
		saferep("WeaponInventory")

		local selected = equip[weapon] and equip[weapon][ctype]
		local fighter = fctrl and fctrl:GetFighter(lp)
		if not fighter then return end
		local item
		for _, fighterItem in fighter.Items or {} do
			if fighterItem.Name == weapon then
				item = fighterItem
				break
			end
		end
		if not item then return end
		local wasEquipped = fighter.EquippedItem == item or item.IsEquipped == true

		local function refreshHotbar()
			local hotbar = fighter.FighterInterface and fighter.FighterInterface.Hotbar
			for _, hotbarSlot in pairs(hotbar and hotbar._hotbar_slots or {}) do
				if hotbarSlot.ClientItem == item then
					if hotbarSlot._Setup then
						pcall(function() return hotbarSlot:_Setup() end)
					end
					if hotbarSlot.UpdateVisuals then
						pcall(function() return hotbarSlot:UpdateVisuals() end)
					end
					break
				end
			end
		end

		if ctype == "Skin" then
			local resolvedSkinName = selected and (selected.ViewModelName or selected.Name)
			item:SetAttribute("Skin", resolvedSkinName)
			if wasEquipped and fighter.EquipItem then
				pcall(function() fighter:EquipItem(item) end)
			end
			refreshHotbar()
		elseif ctype == "Wrap" then
			local wrapName = selected and selected.Name
			item:SetAttribute("Wrap", wrapName)
			if item.ApplyWrap then
				pcall(function() item:ApplyWrap(wrapName) end)
			end
			refreshHotbar()
		elseif ctype == "Charm" then
			local charmName = selected and selected.Name
			item:SetAttribute("Charm", charmName)
			if item.ApplyCharm then
				pcall(function() item:ApplyCharm(charmName) end)
			end
			refreshHotbar()
		elseif ctype == "Finisher" then
			local finisherName = selected and selected.Name
			fcache[weapon] = finisherName
		end
	end)
end

local function applyCosmeticToWeapon(weapon, cosmeticName, ctype, skipRebuild)
	ctype = ctype or cosmeticGuiState.Mode
	equip[weapon] = equip[weapon] or {}

	if cosmeticName == "__random" or cosmeticName == "Random" then
		local pool = {}
		for _, item in ipairs(cosmeticGuiState.Cosmetics) do
			if item.Name ~= "__random" and item.Name ~= "Random" then
				table.insert(pool, item.Name)
			end
		end
		if #pool > 0 then
			cosmeticName = pool[math.random(#pool)]
		else
			cosmeticName = nil
		end
	end

	if not cosmeticName or cosmeticName == "None" or cosmeticName == "" then
		equip[weapon][ctype] = nil
	else
		local data = coss[cosmeticName]
		if data then
			equip[weapon][ctype] = clonecos(cosmeticName, ctype, finv, false)
			if ctype == "Finisher" then
				fcache[weapon] = cosmeticName
			end
		end
	end

	if not skipRebuild then
		rebuildinv()
		saferep("CosmeticInventory")
		saferep("WeaponInventory")
		forceCosmeticUpdate(weapon, ctype)
	end
end

local function makeCosmeticChanger()
	if cosmeticGuiState.Gui then return cosmeticGuiState.Gui end
	rebuildCosmeticLists()

	local host = (gethui and gethui()) or game:GetService("CoreGui")
	local sg = host:FindFirstChild("_MeowCosmeticsHost")
	if not sg then
		sg = Instance.new("ScreenGui")
		sg.Name = "_MeowCosmeticsHost"
		sg.ResetOnSpawn = false
		sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		sg.DisplayOrder = 999
		pcall(function() sg.Parent = host end)
		if not sg.Parent then
			pcall(function() sg.Parent = lp:WaitForChild("PlayerGui", 5) end)
		end
	end
	shared.MeowCosmeticsGui = sg

	-- Exact Screenshot Dimensions & Theme (Compact Sleek Dark UI)
	local gui = Instance.new("Frame")
	gui.Name = "CosmeticChanger"
	gui.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
	gui.BorderColor3 = Color3.fromRGB(34, 34, 38)
	gui.BorderSizePixel = 1
	gui.Position = UDim2.new(0.5, -300, 0.5, -320)
	gui.Size = UDim2.fromOffset(600, 640)
	gui.Visible = (cosmeticGuiState.Wanted == true)
	gui.ZIndex = 900
	gui.Parent = sg
	CosmeticChangerWindow = gui
	shared.CosmeticChangerWindow = gui
	cosmeticGuiState.Gui = gui
	pcall(makeDraggable, gui, title)

	local title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.BorderSizePixel = 0
	title.Font = Enum.Font.Code
	title.Text = "Cosmetic Changer"
	title.TextColor3 = Color3.fromRGB(220, 220, 220)
	title.TextSize = 13
	title.Size = UDim2.new(1, 0, 0, 28)
	title.ZIndex = 901
	title.Parent = gui

	makeDraggable(gui, title)

	local body = Instance.new("Frame")
	body.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
	body.BorderColor3 = Color3.fromRGB(26, 26, 30)
	body.BorderSizePixel = 1
	body.Position = UDim2.fromOffset(10, 28)
	body.Size = UDim2.new(1, -20, 1, -38)
	body.ZIndex = 901
	body.Parent = gui

	local function mkLabel(parent, text, pos, size)
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Font = Enum.Font.Code
		l.Text = text
		l.TextColor3 = Color3.fromRGB(150, 150, 160)
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextSize = 12
		l.Position = pos
		l.Size = size
		l.ZIndex = 902
		l.Parent = parent
		return l
	end

	local function mkInput(parent, placeholder, pos, size)
		local b = Instance.new("TextBox")
		b.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
		b.BorderColor3 = Color3.fromRGB(28, 28, 32)
		b.ClearTextOnFocus = false
		b.Font = Enum.Font.Code
		b.PlaceholderText = placeholder
		b.PlaceholderColor3 = Color3.fromRGB(85, 85, 95)
		b.Text = ""
		b.TextColor3 = Color3.fromRGB(225, 225, 230)
		b.TextSize = 12
		b.TextXAlignment = Enum.TextXAlignment.Left
		b.Position = pos
		b.Size = size
		b.ZIndex = 902
		b.Parent = parent
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 6)
		pad.Parent = b
		return b
	end

	local function mkActionBtn(parent, text, pos, size)
		local btn = Instance.new("TextButton")
		btn.AutoButtonColor = false
		btn.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
		btn.BorderColor3 = Color3.fromRGB(28, 28, 32)
		btn.Font = Enum.Font.Code
		btn.Text = text
		btn.TextColor3 = Color3.fromRGB(220, 220, 225)
		btn.TextSize = 12
		btn.Position = pos
		btn.Size = size
		btn.ZIndex = 902
		btn.Parent = parent
		return btn
	end

	-- 1. Weapon Filter Section
	mkLabel(body, "weapon filter", UDim2.fromOffset(8, 6), UDim2.new(1, -16, 0, 16))
	local weaponSearch = mkInput(body, "grenade launcher...", UDim2.fromOffset(8, 24), UDim2.new(1, -16, 0, 22))

	local weaponGrid = Instance.new("ScrollingFrame")
	weaponGrid.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
	weaponGrid.BorderColor3 = Color3.fromRGB(24, 24, 28)
	weaponGrid.CanvasSize = UDim2.new()
	weaponGrid.ScrollBarThickness = 4
	weaponGrid.Position = UDim2.fromOffset(8, 50)
	weaponGrid.Size = UDim2.new(1, -16, 0, 160)
	weaponGrid.ZIndex = 902
	weaponGrid.Parent = body

	-- 2. Cosmetic Filter Section
	mkLabel(body, "cosmetic filter", UDim2.fromOffset(8, 216), UDim2.new(1, -16, 0, 16))
	local cosmeticSearch = mkInput(body, "red...", UDim2.fromOffset(8, 234), UDim2.new(1, -16, 0, 22))

	local cosmeticGrid = Instance.new("ScrollingFrame")
	cosmeticGrid.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
	cosmeticGrid.BorderColor3 = Color3.fromRGB(24, 24, 28)
	cosmeticGrid.CanvasSize = UDim2.new()
	cosmeticGrid.ScrollBarThickness = 4
	cosmeticGrid.Position = UDim2.fromOffset(8, 260)
	cosmeticGrid.Size = UDim2.new(1, -16, 0, 160)
	cosmeticGrid.ZIndex = 902
	cosmeticGrid.Parent = body

	-- 3. Selector Bar (skin, wrap, charm, finisher)
	local modeText = Instance.new("TextLabel")
	local modeButton = Instance.new("TextButton")
	modeButton.AutoButtonColor = false
	modeButton.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
	modeButton.BorderColor3 = Color3.fromRGB(28, 28, 32)
	modeButton.Position = UDim2.fromOffset(8, 428)
	modeButton.Size = UDim2.new(1, -16, 0, 24)
	modeButton.Text = ""
	modeButton.ZIndex = 902
	modeButton.Parent = body

	modeText.BackgroundTransparency = 1
	modeText.Font = Enum.Font.Code
	modeText.Text = "skin"
	modeText.TextColor3 = Color3.fromRGB(220, 220, 220)
	modeText.TextXAlignment = Enum.TextXAlignment.Left
	modeText.TextSize = 12
	modeText.Position = UDim2.fromOffset(8, 0)
	modeText.Size = UDim2.new(1, -24, 1, 0)
	modeText.ZIndex = 903
	modeText.Parent = modeButton

	local modeArrow = Instance.new("TextLabel")
	modeArrow.BackgroundTransparency = 1
	modeArrow.Font = Enum.Font.Code
	modeArrow.Text = ">"
	modeArrow.TextColor3 = Color3.fromRGB(220, 220, 220)
	modeArrow.TextXAlignment = Enum.TextXAlignment.Right
	modeArrow.TextSize = 12
	modeArrow.Position = UDim2.fromOffset(0, 0)
	modeArrow.Size = UDim2.new(1, -8, 1, 0)
	modeArrow.ZIndex = 903
	modeArrow.Parent = modeButton

	-- 4. Action Buttons
	local applyAll = mkActionBtn(body, "apply selected to all", UDim2.fromOffset(8, 458), UDim2.new(1, -16, 0, 26))

	local halfW = math.floor((600 - 20 - 16 - 6) / 2)
	local reset = mkActionBtn(body, "reset to defaults", UDim2.fromOffset(8, 490), UDim2.fromOffset(halfW, 26))
	local close = mkActionBtn(body, "close", UDim2.fromOffset(8 + halfW + 6, 490), UDim2.fromOffset(halfW, 26))

	-- 5. Footer Text
	local footer = Instance.new("TextLabel")
	footer.BackgroundTransparency = 1
	footer.Font = Enum.Font.Code
	footer.Text = "right click a weapon to toggle the skin changer for it."
	footer.TextColor3 = Color3.fromRGB(120, 120, 130)
	footer.TextSize = 11
	footer.Position = UDim2.fromOffset(8, 524)
	footer.Size = UDim2.new(1, -16, 0, 20)
	footer.ZIndex = 902
	footer.Parent = body

	local function clearChildren(parent)
		for _, ch in ipairs(parent:GetChildren()) do
			if ch:IsA("GuiObject") then ch:Destroy() end
		end
	end

	local function passes(entry, search)
		if not search or search == "" then return true end
		local s = tostring(search):lower()
		return tostring(entry.Name):lower():find(s, 1, true) ~= nil
			or tostring(entry.Display or ""):lower():find(s, 1, true) ~= nil
	end

	local function makeTile(parent, entry, index, selected, callback, rightCallback)
		local col = (index - 1) % cosmeticGuiState.Columns
		local row = math.floor((index - 1) / cosmeticGuiState.Columns)

		local tile = Instance.new("TextButton")
		tile.AutoButtonColor = false
		tile.BackgroundColor3 = selected and Color3.fromRGB(24, 26, 32) or Color3.fromRGB(16, 17, 20)
		tile.BorderColor3 = selected and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(24, 25, 28)
		tile.BorderSizePixel = 1
		tile.Position = UDim2.fromOffset(col * (cosmeticGuiState.TileW + 4) + 4, row * (cosmeticGuiState.TileH + 4) + 4)
		tile.Size = UDim2.fromOffset(cosmeticGuiState.TileW, cosmeticGuiState.TileH)
		tile.ClipsDescendants = true
		tile.Text = ""
		tile.ZIndex = 903
		tile.Parent = parent

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 4)
		corner.Parent = tile

		if selected then
			local stroke = Instance.new("UIStroke")
			stroke.Color = Color3.fromRGB(0, 162, 255)
			stroke.Thickness = 1.2
			stroke.Parent = tile
		end

		if entry.Disabled then
			local dBadge = Instance.new("Frame")
			dBadge.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
			dBadge.Position = UDim2.new(1, -12, 0, 2)
			dBadge.Size = UDim2.fromOffset(8, 8)
			dBadge.ZIndex = 905
			dBadge.Parent = tile
			Instance.new("UICorner", dBadge).CornerRadius = UDim.new(1, 0)
		end

		local img = Instance.new("ImageLabel")
		img.BackgroundTransparency = 1
		img.Image = entry.Image or ""
		img.ScaleType = Enum.ScaleType.Fit
		img.Position = UDim2.fromOffset(6, 4)
		img.Size = UDim2.fromOffset(cosmeticGuiState.TileW - 12, cosmeticGuiState.TileH - 26)
		img.ZIndex = 904
		img.Parent = tile

		local name = Instance.new("TextLabel")
		name.BackgroundTransparency = 1
		name.Font = Enum.Font.Code
		name.Text = entry.Display
		name.TextColor3 = Color3.fromRGB(240, 240, 240)
		name.TextSize = 11
		name.TextWrapped = true
		name.TextScaled = false
		name.Position = UDim2.fromOffset(2, cosmeticGuiState.TileH - 22)
		name.Size = UDim2.fromOffset(cosmeticGuiState.TileW - 4, 20)
		name.ZIndex = 904
		name.Parent = tile

		tile.MouseButton1Click:Connect(function()
			callback(entry)
		end)
		tile.MouseButton2Click:Connect(function()
			if rightCallback then rightCallback(entry) end
		end)
	end

	local function refresh()
		clearChildren(weaponGrid)
		clearChildren(cosmeticGrid)

		local wcount = 0
		for _, entry in ipairs(cosmeticGuiState.Weapons) do
			if passes(entry, cosmeticGuiState.WeaponSearch) then
				wcount += 1
				local isSel = (cosmeticGuiState.SelectedWeapon == entry.Name)
				local isDis = (cosmeticGuiState.DisabledWeapons[entry.Name] == true)
				local itemData = {
					Name = entry.Name,
					Display = entry.Display,
					Image = entry.Image,
					Disabled = isDis
				}
				makeTile(weaponGrid, itemData, wcount, isSel, function(chosen)
					cosmeticGuiState.SelectedWeapon = chosen.Name
					local currentEquip = equip[chosen.Name]
					if currentEquip and currentEquip[cosmeticGuiState.Mode] then
						cosmeticGuiState.SelectedCosmetic = currentEquip[cosmeticGuiState.Mode].Name
					else
						cosmeticGuiState.SelectedCosmetic = nil
					end
					rebuildCosmeticLists()
					refresh()
				end, function(chosen)
					cosmeticGuiState.DisabledWeapons[chosen.Name] = not cosmeticGuiState.DisabledWeapons[chosen.Name]
					refresh()
				end)
			end
		end
		weaponGrid.CanvasSize = UDim2.fromOffset(0, math.max(160, math.ceil(wcount / cosmeticGuiState.Columns) * (cosmeticGuiState.TileH + 4) + 8))

		-- Exact Kicia Random Shuffle Icon
		local randomEntry = {
			Name = "__random",
			Display = "Random",
			Image = "rbxassetid://94238795177693"
		}
		makeTile(cosmeticGrid, randomEntry, 1, cosmeticGuiState.SelectedCosmetic == "__random", function()
			cosmeticGuiState.SelectedCosmetic = "__random"
			if cosmeticGuiState.SelectedWeapon then
				applyCosmeticToWeapon(cosmeticGuiState.SelectedWeapon, "__random", cosmeticGuiState.Mode)
			end
			rebuildCosmeticLists()
			refresh()
		end)

		local ccount = 1
		for _, entry in ipairs(cosmeticGuiState.Cosmetics) do
			if passes(entry, cosmeticGuiState.CosmeticSearch) then
				ccount += 1
				local isSel = (cosmeticGuiState.SelectedCosmetic == entry.Name)
				makeTile(cosmeticGrid, entry, ccount, isSel, function(chosen)
					cosmeticGuiState.SelectedCosmetic = chosen.Name
					if cosmeticGuiState.SelectedWeapon then
						applyCosmeticToWeapon(cosmeticGuiState.SelectedWeapon, chosen.Name, cosmeticGuiState.Mode)
					end
					rebuildCosmeticLists()
					refresh()
				end)
			end
		end
		cosmeticGrid.CanvasSize = UDim2.fromOffset(0, math.max(160, math.ceil(ccount / cosmeticGuiState.Columns) * (cosmeticGuiState.TileH + 4) + 8))
	end

	cosmeticGuiState.Refresh = refresh

	local wSearchThread, cSearchThread
	weaponSearch:GetPropertyChangedSignal("Text"):Connect(function()
		cosmeticGuiState.WeaponSearch = weaponSearch.Text
		if wSearchThread then task.cancel(wSearchThread) end
		wSearchThread = task.delay(0.1, refresh)
	end)
	cosmeticSearch:GetPropertyChangedSignal("Text"):Connect(function()
		cosmeticGuiState.CosmeticSearch = cosmeticSearch.Text
		if cSearchThread then task.cancel(cSearchThread) end
		cSearchThread = task.delay(0.1, refresh)
	end)

	local modes = { "Skin", "Wrap", "Charm", "Finisher" }
	local modeIndex = 1
	modeButton.MouseButton1Click:Connect(function()
		modeIndex = (modeIndex % #modes) + 1
		cosmeticGuiState.Mode = modes[modeIndex]
		modeText.Text = cosmeticGuiState.Mode:lower()
		rebuildCosmeticLists()
		refresh()
	end)

	applyAll.MouseButton1Click:Connect(function()
		local selected = cosmeticGuiState.SelectedCosmetic
		if not selected then return end
		for _, weapon in ipairs(cosmeticGuiState.Weapons) do
			applyCosmeticToWeapon(weapon.Name, selected, cosmeticGuiState.Mode, true)
			task.defer(forceCosmeticUpdate, weapon.Name, cosmeticGuiState.Mode)
		end
		rebuildinv()
		saferep("CosmeticInventory")
		saferep("WeaponInventory")
		rebuildCosmeticLists()
		refresh()
	end)

	reset.MouseButton1Click:Connect(function()
		table.clear(equip)
		table.clear(fcache)
		rebuildinv()
		saferep("WeaponInventory")
		rebuildCosmeticLists()
		refresh()
	end)

	close.MouseButton1Click:Connect(function()
		cosmeticGuiState.Wanted = false
		gui.Visible = false
	end)

	local nextCosmeticGuiUpdate = 0
	RunService.Heartbeat:Connect(function()
		local now = os.clock()
		if now < nextCosmeticGuiUpdate then return end
		nextCosmeticGuiUpdate = now + 0.1
		gui.Visible = (cosmeticGuiState.Wanted == true)
	end)

	refresh()
	return gui
end

shared.MeowCosmeticChanger = nil
shared.MeowCosmeticChanger = {
	Toggle = function()
		cosmeticGuiState.Wanted = not cosmeticGuiState.Wanted
		local win = makeCosmeticChanger()
		if win then
			win.Visible = (cosmeticGuiState.Wanted == true)
		end
		if shared.MeowCosmeticsGui then
			shared.MeowCosmeticsGui.Enabled = (cosmeticGuiState.Wanted == true)
		end
		if cosmeticGuiState.Wanted then
			rebuildCosmeticLists()
			if cosmeticGuiState.Refresh then cosmeticGuiState.Refresh() end
		end
		return cosmeticGuiState.Wanted
	end,
	SetVisible = function(visible)
		cosmeticGuiState.Wanted = (visible == true)
		local win = makeCosmeticChanger()
		if win then
			win.Visible = (visible == true)
		end
		if shared.MeowCosmeticsGui then
			shared.MeowCosmeticsGui.Enabled = (visible == true)
		end
		if visible then
			rebuildCosmeticLists()
			if cosmeticGuiState.Refresh then cosmeticGuiState.Refresh() end
		end
	end,
	Refresh = function()
		rebuildCosmeticLists()
		if cosmeticGuiState.Refresh then cosmeticGuiState.Refresh() end
	end,
	GetEquipData = function()
		local export = {}
		for w, cats in pairs(equip) do
			export[w] = {}
			for cat, data in pairs(cats) do
				export[w][cat] = data and data.Name or nil
			end
		end
		return export
	end,
	LoadEquipData = function(data)
		if type(data) ~= "table" then return end
		for w, cats in pairs(data) do
			if type(cats) == "table" then
				for cat, name in pairs(cats) do
					applyCosmeticToWeapon(w, name, cat, true)
					task.defer(function()
						pcall(function() return forceCosmeticUpdate(w, cat) end)
					end)
				end
			end
		end
		rebuildinv()
		saferep("CosmeticInventory")
		saferep("WeaponInventory")
		if cosmeticGuiState.SelectedWeapon then
			local currentEquip = equip[cosmeticGuiState.SelectedWeapon]
			if currentEquip and currentEquip[cosmeticGuiState.Mode] then
				cosmeticGuiState.SelectedCosmetic = currentEquip[cosmeticGuiState.Mode].Name
			else
				cosmeticGuiState.SelectedCosmetic = nil
			end
		end
		rebuildCosmeticLists()
		if cosmeticGuiState.Refresh then cosmeticGuiState.Refresh() end
	end,
	Apply = applyCosmeticToWeapon,
	State = cosmeticGuiState
}

-- Ensure GUI is created and visible immediately if enabled in menu
pcall(function()
    makeCosmeticChanger()
    if flags.show_cosmetics_changer ~= false then
        shared.MeowCosmeticChanger.SetVisible(true)
    end
end)

end)

local function initCosmeticChangerPill()
    local coreGui = (gethui and gethui()) or game:GetService("CoreGui")
    local sg = Instance.new("ScreenGui")
    sg.Name = "_MeowCosmeticPill"
    sg.ResetOnSpawn = false
    pcall(function() sg.Parent = coreGui end)
    if not sg.Parent then
        pcall(function() sg.Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 0.5) end)
    end

    local pill = Instance.new("TextButton")
    pill.Text = "Cosmetic Changer"
    pill.TextColor3 = Color3.fromRGB(210, 210, 220)
    pill.Font = Enum.Font.Code
    pill.TextSize = 11
    pill.Size = UDim2.fromOffset(130, 24)
    pill.Position = UDim2.new(1, -145, 1, -34)
    pill.BackgroundColor3 = Color3.fromRGB(14, 15, 19)
    pill.BorderSizePixel = 0
    pill.Parent = sg
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 4)
    local s = Instance.new("UIStroke", pill)
    s.Color = Color3.fromRGB(0, 162, 255)
    s.Thickness = 1

    pill.MouseButton1Click:Connect(function()
        if shared.MeowCosmeticChanger and shared.MeowCosmeticChanger.Toggle then
            shared.MeowCosmeticChanger.Toggle()
        elseif CosmeticChangerWindow then
            CosmeticChangerWindow.Visible = not CosmeticChangerWindow.Visible
        end
    end)
end

task.spawn(initMusicPlayer)
task.spawn(initKeybindsWidget)
task.spawn(initCosmeticChangerPill)



end, function(problem)
    return tostring(problem) .. " | " .. tostring(debug.traceback())
end)
if __rivalsOk then
    print("[Rivals] 4/4 all features loaded")
else
    warn("[Rivals] failed to load: " .. tostring(__rivalsError))
    pcall(function()
        local first = tostring(__rivalsError):match("^[^|]*") or tostring(__rivalsError)
        Library.notifications:create_notification({ name = "Rivals failed to load", info = first, lifetime = 15 })
        Library:init_config(window)
    end)
end