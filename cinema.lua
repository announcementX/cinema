local rawIds = {"132368352553305", "18291665870", "98026680201132", "131038085586078", "124848758292901", "102702456691083", "71060762665814", "13649275722", "114627179152914", "111995775843092", "10278817913", "15182598429", "88976128383566", "130100436061793", "136475413663701", "114337576202265", "94448332141107", "105913930921103", "129081706865017", "88357444992691", "100554300087484", "4005277643", "122884547225977", "132955977555155", "94996660905932", "114538442604896", "7142776176", "97199708287276", "138940369149997", "11302636298", "138747548721301", "137094573872249", "109564523243844", "139914313180054", "17570803514", "74554186549017", "70445352615861", "85647707314961", "82507203313177", "71659570066617", "15044617616", "10588905360", "11382039779", "119004127910615", "115487814080533", "120716053072894", "99992178830408", "84764097818725", "132727354475024", "138827221471274", "130242493168062", "125000802978101", "12743955356", "137827480761994", "109373221072790", "12654524477", "83071286717166", "81541109691375", "79411506776381", "92292471022741", "15644917459", "100945519081160", "10142071428", "16738673719", "18428890247", "12508206453", "70372708557944", "118146636539147", "87848522843844", "130713578468429", "81594089544073", "89791059735832", "137613641403792", "917494938", "79526086572012", "105209323035053"}

local playlist = {}
for _, id in ipairs(rawIds) do
	table.insert(playlist, "rbxthumb://type=Asset&id="..id.."&w=768&h=432")
end

local LP = game:GetService("Players").LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local HRP = Char:WaitForChild("HumanoidRootPart")

local rootPos = HRP.Position + Vector3.new(0, 200, 0)
local cinema = Instance.new("Model", workspace)
cinema.Name = "XU"

local function build(name, size, cf, color, mat)
	local p = Instance.new("Part", cinema)
	p.Name = name; p.Size = size; p.CFrame = cf
	p.Anchored = true; p.Color = color or Color3.fromRGB(10, 10, 10)
	p.Material = mat or Enum.Material.SmoothPlastic
	return p
end

build("Floor", Vector3.new(160, 1, 240), CFrame.new(rootPos))
build("Ceiling", Vector3.new(160, 1, 240), CFrame.new(rootPos + Vector3.new(0, 100, 0)))
build("L_Wall", Vector3.new(2, 100, 240), CFrame.new(rootPos + Vector3.new(80, 50, 0)))
build("R_Wall", Vector3.new(2, 100, 240), CFrame.new(rootPos + Vector3.new(-80, 50, 0)))
build("F_Wall", Vector3.new(160, 100, 2), CFrame.new(rootPos + Vector3.new(0, 50, 120)))
build("B_Wall", Vector3.new(160, 100, 2), CFrame.new(rootPos + Vector3.new(0, 50, -120)))

local backFrame = build("BlackCurtain", Vector3.new(140, 80, 1), CFrame.new(rootPos + Vector3.new(0, 50, 115)), Color3.new(0,0,0))
local displayPart = build("DisplayPart", Vector3.new(130, 75, 0.1), backFrame.CFrame * CFrame.new(0, 0, -15))
displayPart.Transparency = 1 
for i = 1, 10 do
	local z = 60 - (i * 18)
	local h = i * 7
	local step = build("Step", Vector3.new(150, h, 18), CFrame.new(rootPos + Vector3.new(0, h/2, z)), Color3.fromRGB(20,20,20))
	
	for x = -65, 65, 22 do
		local seatCF = step.CFrame * CFrame.new(x, h/2 + 2, 0)
		local seat = build("Seat", Vector3.new(12, 5, 12), seatCF, Color3.fromRGB(150, 0, 0))
		build("Back", Vector3.new(12, 15, 2), seat.CFrame * CFrame.new(0, 4, -5), Color3.fromRGB(110, 0, 0))
	end
end

spawn(function()
	HRP.Anchored = true
	local viewPos = rootPos + Vector3.new(0, 75, -100)	for i = 1, 60 do
		HRP.CFrame = CFrame.new(viewPos, displayPart.Position)
		wait(0.01)
	end
	HRP.Anchored = false
end)

local function addGui(face)
	local sg = Instance.new("SurfaceGui", displayPart)
	sg.Face = face
	sg.CanvasSize = Vector2.new(1920, 1080)
	sg.AlwaysOnTop = true
	sg.LightInfluence = 0
	local img = Instance.new("ImageLabel", sg)
	img.Size = UDim2.new(1, 0, 1, 0)
	img.BackgroundTransparency = 1
	img.ScaleType = Enum.ScaleType.Fit
	return img
end

local img1 = addGui(Enum.NormalId.Front)
local img2 = addGui(Enum.NormalId.Back)

spawn(function()
	while true do
		for _, url in ipairs(playlist) do
			img1.Image = url
			img2.Image = url
			wait(5)
		end
	end
end)
