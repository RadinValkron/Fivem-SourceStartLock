Citizen.CreateThread(function()
    local expectedLicense = "Your License Must here"
    local licenseKey = GetConvar("sv_licenseKey", "none")

    if licenseKey ~= expectedLicense then
        print("[License Checker] Invalid license key detected!")
        Wait(1000)
        if GetResourceState("essentialmode") == "started" then
            StopResource("essentialmode")
            print("[License Checker] essentialmode has been disabled due to invalid license.")
        end
    else
        print("[License Checker] License key valid.")
    end
end)
