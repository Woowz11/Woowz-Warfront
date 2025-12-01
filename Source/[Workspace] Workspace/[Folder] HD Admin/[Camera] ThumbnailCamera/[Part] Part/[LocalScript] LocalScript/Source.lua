--Feel free to delete the 'ThumbnailCamera' and 'Part'. I use this for the model's thumbnail.


--[[
local thumbnailCamera = workspace["HD Admin"].ThumbnailCamera
local part = thumbnailCamera.Part
local workspaceCamera = game.Workspace.Camera
workspaceCamera.CameraSubject = part
workspaceCamera.CameraType = "Fixed"
workspaceCamera.CoordinateFrame = part.CFrame * CFrame.Angles(0, math.rad(180), 0) * CFrame.new(0,0,3)
workspaceCamera.Focus = part.CFrame
thumbnailCamera.CameraSubject = workspaceCamera.CameraSubject
thumbnailCamera.CameraType = workspaceCamera.CameraType
thumbnailCamera.CoordinateFrame = workspaceCamera.CoordinateFrame
thumbnailCamera.Focus = workspaceCamera.Focus
--]]