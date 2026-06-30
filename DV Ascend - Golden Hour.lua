local gamma = 1.0
local dvrflct = 2
local lineglare = 0

function init_pure_script()

    

	pure.script.ui.addPage("About")
	pure.script.ui.addPage("Exposure")
	pure.script.ui.addSeparator()
    pure.script.ui.addText("Exposure/Brightness Control")
	pure.script.ui.addSeparator()
    pure.script.ui.addSliderFloat("DV Magic", 0.5, 0.0, 1.0, "Light & shadow manipulation, good for photography.")
    pure.script.ui.addSeparator()
	pure.script.ui.addSliderFloat("Day Multiplier", -0.3, -5.0, 5.0)
	pure.script.ui.addSliderFloat("Night Multiplier", 0.0, -5.0, 5.0)
	pure.script.ui.addSliderFloat("Cockpit Bias", 0.0, -1.0, 5.0)
	pure.script.ui.addSliderFloat("Exterior Bias", 0.0, -1.0, 5.0)
    pure.script.ui.addSliderFloat("Exposure Target", 1.3, 0.0, 10.0)
    pure.script.ui.addSliderFloat("Exposure Sensitivity", 2.14, 0.0, 10.0)
	pure.script.ui.addSliderFloat("Day Limit", 0.18, 0.0, 2.0)
	pure.script.ui.addSliderFloat("Twilight Limit", 0.54, 0.0, 2.0)
	pure.script.ui.addSliderFloat("Night Limit", 0.65, 0.0, 2.0)

	pure.script.ui.addPage("Boost")
    pure.script.ui.addText("Boost Exposure")
	pure.script.ui.addSeparator()
	pure.script.ui.addSliderFloat("Twilight Boost", 1.0, -5.0, 5.0)
	pure.script.ui.addSliderFloat("Bad Weather Boost", 0.0, -5.0, 5.0)
	pure.script.ui.addSliderFloat("Bad Weather Limit (Day)", 0.35, 0.0, 5.0)
	pure.script.ui.addSliderFloat("Bad Weather Limit (Twilight)", 0.8, 0.0, 5.0)
	pure.script.ui.addSliderFloat("Cloudy Boost", 0.0, 0.0, 10.0)
	pure.script.ui.addSliderFloat("Cloudy Limit (Day)", 0.2, 0.0, 2.0)
	pure.script.ui.addSliderFloat("Cloudy Limit (Twilight)", 0.0, 0.0, 2.0)

    pure.script.ui.addText("Reflections")
    pure.script.ui.addSeparator()
    pure.script.ui.addRadioButtons("Reflections Preset", dvrflct, "DV, Default, Photo Mode")
    pure.script.ui.addSliderFloat("Reflections Multiplier", 1.0, 0.6, 2.0)
    pure.script.ui.addSliderFloat("CPL Control", 0.05, 0.0, 0.99, "CPL Manipulation for Photo Mode")

	pure.script.ui.addPage("Gamma & Temperature")
    pure.script.ui.addText("Gamma")
	pure.script.ui.addSeparator()
	pure.script.ui.addSliderFloat("Global gamma", 0.2, -2.0, 2.0)
	pure.script.ui.addSliderFloat("Night Gamma", 0.25, 0.0, 2.0)
	pure.script.ui.addSliderFloat("Bad Weather Gamma", 1.0, -1.0, 2.0)
	pure.script.ui.addSliderFloat("Clouds Gamma", 1.0, -1.0, 2.0)

	pure.script.ui.addText("Color Temperature/White Balance")
	pure.script.ui.addSeparator()
	pure.script.ui.addSliderFloat("Night", 0.2, 0.0, 1.0)
	pure.script.ui.addSliderFloat("Bad Weather", 0.4, 0.0, 1.0)

	pure.script.ui.addPage("Lights")
    pure.script.ui.addText("Night Lights")
	pure.script.ui.addSeparator()
	pure.script.ui.addSliderFloat("Lights Bounce", 1.0, 0, 10.0)
	pure.script.ui.addSliderFloat("Lights Displays", 1.1, 0, 10.0)
	pure.script.ui.addSliderFloat("Lights Emissive", 2.0, 0, 10.0)
	
	pure.script.ui.addText("Glare & Bloom")
	pure.script.ui.addSeparator()
	pure.script.ui.addSliderFloat("Global Luminance", 1.3, 0, 3.0)
	pure.script.ui.addSliderFloat("Threshold", 2.35, 0, 10.0)
	pure.script.ui.addSliderFloat("Night Luminance", 7.5, 0, 10.0)
	pure.script.ui.addSliderFloat("Night Threshold", 1.0, 0.00, 1.0)
	pure.script.ui.addSeparator()

    pure.script.ui.addSeparator()
    pure.script.ui.addRadioButtons("Anamorphic Glare", lineglare, "Disabled, Enabled")
    pure.script.ui.addSeparator()

	pure.script.ui.addText("Sun & Moon")
	pure.script.ui.addSliderFloat("Sun Size", 2, 0, 10)
	pure.script.ui.addSliderFloat("Moon Size", 2, 0, 20)
	
    pure.script.ui.addSeparator()
    pure.script.ui.addText("Godrays Parameters")
    pure.script.ui.addSliderFloat("Sun Godrays Intensity", 0.2, 0, 1.5)
    pure.script.ui.addSliderFloat("Sun Godrays Saturation", 0.8, 0, 1.5)
    pure.script.ui.addSliderFloat("Sun Godrays Length", 3, 0, 10)
    pure.script.ui.addSliderFloat("Godrays Noise Mask", 0, -20, 20)
    pure.script.ui.addSliderFloat("Godrays Angle Attenuation", 30, 0, 30)
    pure.script.ui.addSliderFloat("Godrays Glare Multi", 0, -5000, 5000)
    pure.script.ui.addSliderFloat("Godrays Depth", 0, 0, 2000)
    pure.script.ui.addSliderFloat("Moon Godrays Amount", 1, 0, 10)
    pure.script.ui.addSliderFloat("Interior Sun Godrays Length", 2, -5, 10)
    pure.script.ui.addSliderFloat("Interior Godrays Noise Mask", 0, -2000, 2000)
    pure.script.ui.addSliderFloat("Interior Godrays Glare Multi", 0, -5000, 5000)
    pure.script.ui.addSliderFloat("Interior Godrays Depth", 0, 0, 2000)
    pure.script.ui.addSliderFloat("Interior Moon Godrays Amount", 1, 0, 10)
	
	pure.script.weather.addVariable("FewCloudsFix", 0.0)
	pure.script.weather.setVariable("FewCloudsFix", "FewClouds", 0.014)
	pure.script.ui.addPage("Exp. Base")
	
	pure.exposure.useCBE(true)
    pure.light.setSpectrumAdaption(0.50)
    pure.light.setVAOAdaption(true)
    pure.light.setLambertGamma(1.7)

    if pure.system.isVR then
        pure.script.tools.handleExposure(2, {method = 5, target = 1.5, mix = 0.85})
        pure.config.set( "ui.white_reference_point", 0.7, true)
    else
        pure.script.tools.handleExposure(2, {method = 5, target = 4.0, mix = 0.85})
    end

    if ac.getPatchVersionCode() >= 2651 then
        ac.onPostProcessing(function(ppyebis)
            if lineglare == 2 then
                ppyebis.glareAnamorphic = true
            else
                ppyebis.glareAnamorphic = false
            end
        end)
    end
end

local _l_tmp_hsv = hsv(0,0,0)
local _l_tmp_rgb = rgb(0,0,0)
local cam_sun_face = 0

function update_pure_script(dt)

    lineglare = pure.script.ui.getValue("Anamorphic Glare")
	local expMultD = pure.script.ui.getValue("Day Multiplier")
    local expMultN = pure.script.ui.getValue("Night Multiplier")
	local expInterior = pure.script.ui.getValue("Cockpit Bias")
	local expExterior = pure.script.ui.getValue("Exterior Bias")
	local expLimitsN = pure.script.ui.getValue("Night Limit")
	local expLimitsDsk = pure.script.ui.getValue("Twilight Limit")*0.2
	local expLimitsD = pure.script.ui.getValue("Day Limit")*0.2
	local globalGamma = pure.script.ui.getValue("Global gamma")*0.25
	local nightGamma = pure.script.ui.getValue("Night Gamma")*0.5
	local badWeatherGammaVar = pure.script.ui.getValue("Bad Weather Gamma")*0.2
	local cloudsGamma = pure.script.ui.getValue("Clouds Gamma")*0.2
	local cspBounce = pure.script.ui.getValue("Lights Bounce")
	local cspDisplays = pure.script.ui.getValue("Lights Displays")
	local cspEmissive = pure.script.ui.getValue("Lights Emissive")
	local expBadness = pure.script.ui.getValue("Bad Weather Boost")
	local expBadnessLimitD = pure.script.ui.getValue("Bad Weather Limit (Day)")*0.2
	local expBadnessLimitN = pure.script.ui.getValue("Bad Weather Limit (Twilight)")*0.2
	local expDuskBoost = pure.script.ui.getValue("Twilight Boost")
	local colorTempNight= pure.script.ui.getValue("Night")
	local colorTempBadness = pure.script.ui.getValue("Bad Weather")
    local photo_realistic = pure.script.ui.getValue("DV Magic")

	local duskdawn = pure.mod.duskdawn(0)
	local sunsize = pure.script.ui.getValue("Sun Size") * (1 + 1.5 * duskdawn) * day_compensate(0)
	local moonsize = pure.script.ui.getValue("Moon Size")*night_compensate(0)
    cam_sun_face = pure.utils.CamFacesSun()
	local overcastVar = pure.world.getOvercast()
	local badness = pure.world.getBadness()
	local fogVar = pure.world.getFog()
	local expMultBadness = expBadness*badness*pure.mod.twilight(0)
	local colorBadness = (colorTempBadness*overcastVar)+(colorTempBadness*fogVar)*pure.mod.twilight(0)
	local cloudCover = pure.world.getCloudCoverage()*pure.mod.twilight(0)
	local cloudsGammaVar = cloudsGamma*cloudCover-(overcastVar*cloudsGamma)-(fogVar*cloudsGamma)*pure.mod.twilight(0)
	local badWeatherGamma = badWeatherGammaVar*badness*pure.mod.twilight(0)
	local expBadnessLD = expBadnessLimitD*badness
	local expBadnessLN = expBadnessLimitN*badness
	local expDusk = expDuskBoost-(badness*expDuskBoost)

	local expTarget = pure.script.ui.getValue("Exposure Target")
	local expSensty = pure.script.ui.getValue("Exposure Sensitivity")
	pure.exposure.cbe.setTarget(__IntD(1, 0+expTarget, 0.5))
	pure.exposure.cbe.setSensitivity(__IntD(1, 0+expSensty, 0.5))

	pure.exposure.cbe.setAdaptionSpeeds(10, 1)

	local cloudCoverMult = pure.script.ui.getValue("Cloudy Boost")*0.5
	local cloudCoverLimitD = pure.script.ui.getValue("Cloudy Limit (Day)")*0.1
	local cloudCoverLimitN = pure.script.ui.getValue("Cloudy Limit (Twilight)")*0.1

	local cloudCoverM = (cloudCover*cloudCoverMult)-(fogVar*0.008)
	local cloudCoverLD = (cloudCover*cloudCoverLimitD)-(fogVar*0.008)
	local cloudCoverLN = (cloudCover*cloudCoverLimitN)-(fogVar*0.008)

	local FewCloudsVar = pure.script.weather.getVariable("FewCloudsFix")

	if 	pure.config.get("clouds_render.method") > 0 then
	FewCloudsFixExp = __IntD(0.0,FewCloudsVar,0.9)
	else
	FewCloudsFixExp = 0.0 
	end

	local expMult = 2.26+expMultD+expMultBadness+(expDusk*duskdawn)+cloudCoverM

	if ac.isInteriorView() then
	pure.exposure.cbe.setMultiplier(expMult*pure.mod.twilight(1.0+expMultN)+expInterior)
    else
	pure.exposure.cbe.setMultiplier(expMult*pure.mod.twilight(1.0+expMultN)+expExterior)
	end

	local cbeLimitNight = 0+expLimitsN+cloudCoverLN+expBadnessLN
	local cbeLimitDay = 0+expLimitsD+cloudCoverLD+expBadnessLD
	local cbeLimitDsk = 0+expLimitsDsk+cloudCoverLN+expBadnessLN
	pure.exposure.cbe.setLimits(pure.mod.dayCurve(cbeLimitDsk, cbeLimitDay+FewCloudsFixExp, 0.5), cbeLimitNight)

    -- Apply DV Magic exposure darkening on top of the multiplier set above
    local current_mult = pure.exposure.cbe.getMultiplier()
    pure.exposure.cbe.setMultiplier(current_mult * (1 - 0.2 * photo_realistic))

    -- CBE mix = 1 means full CBE control over final exposure
    pure.exposure.setCBEMix(1)

    -- Godrays parameters
    local godraysDay       = pure.script.ui.getValue("Sun Godrays Length") * day_compensate(0)
    local godraysNight     = pure.script.ui.getValue("Moon Godrays Amount") * night_compensate(0)
    local godraysDepth     = pure.script.ui.getValue("Godrays Depth") * 0.00001
    local godraysGlare     = pure.script.ui.getValue("Godrays Glare Multi")
    local godraysAngle     = pure.script.ui.getValue("Godrays Angle Attenuation")
    local godraysNoise     = pure.script.ui.getValue("Godrays Noise Mask")
    local intGodraysDay    = pure.script.ui.getValue("Interior Sun Godrays Length") * day_compensate(0)
    local intGodraysNight  = pure.script.ui.getValue("Interior Moon Godrays Amount") * night_compensate(0)
    local intGodraysDepth  = pure.script.ui.getValue("Interior Godrays Depth") * 0.00001
    local intGodraysGlare  = pure.script.ui.getValue("Interior Godrays Glare Multi")
    local intGodraysNoise  = pure.script.ui.getValue("Interior Godrays Noise Mask")
    local godraysIntensity = pure.script.ui.getValue("Sun Godrays Intensity") * 20
    local godraysSaturation = pure.script.ui.getValue("Sun Godrays Saturation")

    if pure.pp.isEnabled() then
        if ac.isInteriorView() then
            ac.setGodraysLength((intGodraysDay + intGodraysNight) * pure.pp.getGodraysModulator())
            ac.setGodraysGlareRatio(pure.mod.dayCurve(0.0000, 0.0000, 0.00001) * intGodraysGlare)
            ac.setGodraysNoiseMask(0.1 + intGodraysNoise)
            ac.setGodraysDepthMapThreshold(0.99995 - intGodraysDepth)
        else
            ac.setGodraysLength((godraysDay + godraysNight) * pure.pp.getGodraysModulator())
            ac.setGodraysGlareRatio(pure.mod.dayCurve(0.0001, 0.0005, 0.00001) * godraysGlare)
            ac.setGodraysNoiseMask(0.1 + godraysNoise)
            ac.setGodraysDepthMapThreshold(0.99995 - godraysDepth)
        end
        ac.setGodraysAngleAttenuation(godraysAngle)
        ac.setGodraysNoiseFrequency(0.00)
        ac.setPpTonemapGamma(gamma * pure.pp.getGammaModulator())

        if ac.getPatchVersionCode() >= 2051 then
            pure.utils.RGBtoHSV(_l_tmp_hsv, pure.light.getLightsource())
            _l_tmp_hsv.v = _l_tmp_hsv.v * godraysIntensity
            _l_tmp_hsv.s = _l_tmp_hsv.s * godraysSaturation
            pure.utils.HSVtoRGB(_l_tmp_rgb, _l_tmp_hsv.h, _l_tmp_hsv.s, _l_tmp_hsv.v)
            ac.setGodraysCustomColor(_l_tmp_rgb)
        end
    end

    -- Legacy godrays color fix for CSP versions before 1.78
    if ac.getPatchVersionCode() < 2051 then
        pure.utils.RGBtoHSV(_l_tmp_hsv, pure.light.getLightsource())
        _l_tmp_hsv.h = _l_tmp_hsv.h + 12.5 * (1 - pure.mod.sun(0))
        _l_tmp_hsv.v = _l_tmp_hsv.v * pure.mod.sun(0.5) * 0.1
        _l_tmp_hsv.s = _l_tmp_hsv.s * pure.mod.dayCurve(1.0, 0.5, 0.35)
        pure.utils.HSVtoRGB(_l_tmp_rgb, _l_tmp_hsv.h, _l_tmp_hsv.s, _l_tmp_hsv.v)
        ac.setGodraysCustomColor(_l_tmp_rgb)
    end

	if 	pure.config.get("clouds_render.method") > 0 then
	pure.config.set("vao.amount", __IntD(1, 0.7+(overcastVar*0.3), 0.8), true)
	pure.config.set("light.sun.level", pure.mod.dayCurve(1.0, 0.845, 0.3), true)
	else
	pure.config.set("vao.amount", 1, true)
	pure.config.set("light.sun.level", pure.mod.dayCurve(1.0, 1-(cloudCover*0.6)+(overcastVar*0.3), 0.3), true)
	end	

	pure.config.set("csp_lights.bounce", 1.5*pure.mod.twilight(0+cspBounce), true)
	pure.config.set("csp_lights.displays", pure.mod.day(0+cspDisplays), true)
	pure.config.set("csp_lights.emissive", pure.mod.twilight(0+cspEmissive), true)
	pure.config.set("pp.gamma", __IntD(1.0*pure.mod.day(1.0+nightGamma)+cloudsGammaVar+(duskdawn*0.08), 1.0+(cloudsGammaVar*0.5), 0.5)+globalGamma+badWeatherGamma, true)
	pure.config.set("pp.saturation", pure.mod.twilight(0.95), true)
	pure.config.set("pp.color_temperature", pure.mod.day(0.97+(colorTempNight*0.2))+(colorBadness*0.1), true)
	pure.config.set("pp.godrays", 1.3, true)
	pure.config.set("light.sun.speculars", 1.6, true)
	pure.config.set("clouds2D.brightness", pure.mod.twilight(1+(duskdawn*0.68)), true)
	pure.config.set("pp.saturation", pure.mod.twilight(1+(duskdawn*0.68)), true)
	pure.config.set("clouds2D.contrast", 1.15*pure.mod.twilight(1.3695+(duskdawn*1.15)), true)
	pure.config.set("light.ambient.saturation", 1.15*pure.mod.twilight(2.3695-(duskdawn*0.85)), true)
	-- Golden Hour sun level: bell curve peaks during twilight, fades back to night
	local ghSunBoost = duskdawn * (1 - duskdawn) * 4
	local baseSunLevel = pure.mod.dayCurve(1.0, 0.845, 0.3)
	pure.config.set("light.sun.level", baseSunLevel + ghSunBoost * 1.5, true)
	local baseSunSat = pure.mod.dayCurve(1.0, 0.85, 0.3)
	pure.config.set("light.sun.saturation", baseSunSat + ghSunBoost * 1.2, true)

    -- DV Magic ambient light
    pure.config.set("light.ambient.level",
        (1 - 0.25 * cam_sun_face) * (1 - 0.5 * photo_realistic^3), true)
    pure.config.set("light.advanced_ambient_light",
        (1.0 - 0.65 * cam_sun_face) * (1 - 0.5 * photo_realistic^2), true)
    pure.config.set("reflections.emissive_boost", 1 + 4 * photo_realistic, true)

    if pure.config.get("light.advanced_ambient_lightV2_sun") then
        pure.config.set("light.advanced_ambient_lightV2_sun",
            pure.mod.dayCurve(1.80, 1.25, 2) * (1 - 0.3 * photo_realistic), true)
    end

    -- Reflections preset
    dvrflct = pure.script.ui.getValue("Reflections Preset")
    local reflPreset = dvrflct
    local refset, fresset, reflSat, cplI, cplR, cplY, cplE

    if reflPreset == 1 then
        refset = math.clamp(
            0.7
            + 0.30 * pure.world.getRainFX_Wetness()
            + 0.10 * pure.mod.night(0)
            + 0.10 * math.saturate((pure.exposure.getCalculatedValue() - 0.8) / 1.0)
            - 0.10 * pure.world.getCloudCoverage(),
            0.20, 0.85)
        fresset = math.clamp(
            math.lerp(0.95, 1.1, pure.mod.day(0))
            - 0.10 * pure.world.getRainFX_Wetness()
            + 0.05 * pure.world.getCloudCoverage()
            - 0.1 * math.saturate(pure.mod.duskdawn(0) * 1.5),
            0.90, 1.25)
        reflSat = math.clamp(
            0.70
            + 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5)
            - 0.05 * pure.world.getCloudCoverage(),
            0.60, 0.85)
        cplI = math.clamp(
            0.10
            + 0.30 * math.saturate(1.0 - math.abs(math.saturate((pure.stellar.getSunElevation() + 2.0) / 6.0) - 0.5) * 2.0)
            + 0.20 * pure.world.getHumidity(),
            0.0, 0.60) * pure.mod.day(0)
        cplR = 0.0
        cplY = 90
        cplE = 0.10 * pure.world.getRainFX_Wetness() * pure.mod.day(0)

    elseif reflPreset == 2 then
        refset = math.clamp(
            1.20
            + 0.25 * pure.world.getRainFX_Wetness()
            + 0.10 * math.saturate((pure.exposure.getCalculatedValue() - 0.8) / 1.0)
            + 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5),
            0.45, 1.10)
        fresset = math.clamp(
            0.85
            - 0.05 * pure.world.getRainFX_Wetness()
            - 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5),
            0.70, 1.00)
        reflSat = math.clamp(
            0.85
            + 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5)
            + 0.05 * math.saturate((pure.exposure.getCalculatedValue() - 0.8) / 1.0),
            0.75, 1.00)
        cplI = math.clamp(
            0.25
            + 0.45 * math.saturate(1.0 - math.abs(math.saturate((pure.stellar.getSunElevation() + 2.0) / 6.0) - 0.5) * 2.0)
            + 0.20 * pure.world.getHumidity(),
            0.0, 1.00) * (pure.mod.day(0) + 0.25 * math.saturate(pure.mod.duskdawn(0) * 1.5))
        cplR = math.sin(ac.getSim().timeSeconds * 6.283185307179586 * 0.03) * 4.0
        cplY = 80
        cplE = 0.35 * (math.saturate(pure.mod.duskdawn(0) * 1.5) + 0.5 * pure.world.getRainFX_Wetness())

    elseif reflPreset == 3 then
        refset = math.clamp(
            0.50 * pure.script.ui.getValue("Reflections Multiplier")
            + 0.20 * pure.world.getRainFX_Wetness()
            + 0.10 * math.saturate((pure.exposure.getCalculatedValue() - 0.8) / 1.0)
            + 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5),
            0.10, 1.50)
        fresset = math.clamp(
            0.90 + 0.30 * (1.0 - math.saturate(pure.script.ui.getValue("Reflections Multiplier")))
            - 0.05 * pure.world.getRainFX_Wetness()
            - 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5),
            0.60, 1.60)
        reflSat = math.clamp(
            0.80
            + 0.10 * math.saturate(pure.script.ui.getValue("Reflections Multiplier")) * 0.5
            + 0.05 * math.saturate(pure.mod.duskdawn(0) * 1.5),
            0.60, 1.20)
        cplI = math.clamp(
            math.saturate(pure.script.ui.getValue("CPL Control")),
            0.0, 1.0) * (pure.mod.day(0) + 0.25 * math.saturate(pure.mod.duskdawn(0) * 1.5))
        cplR = math.sin(ac.getSim().timeSeconds * 6.283185307179586 * 0.03)
               * (4.0 * math.saturate(pure.script.ui.getValue("CPL Control")))
        cplY = math.lerp(90, 80, math.saturate(pure.script.ui.getValue("CPL Control")))
        cplE = 0.50 * math.saturate(pure.script.ui.getValue("CPL Control"))
    end

    if reflPreset ~= 3 then
        if dvrflct < 2 then
            fresset = 0.95
        elseif dvrflct < 3 then
            fresset = 1.265
        end
    end

    ac.setFresnelGamma(fresset)
    if reflPreset == 3 then
        pure.camera.setCPL(cplI, cplR, cplY, cplE)
    end
    pure.config.set("reflections.saturation", reflSat, true)
    pure.config.set("reflections.level",      refset,  true)

	local Glare = pure.script.ui.getValue("Global Luminance")
    local GlareN = pure.script.ui.getValue("Night Luminance")*0.1
	local Bloom = pure.script.ui.getValue("Threshold")
    local BloomN = pure.script.ui.getValue("Night Threshold")*0.09

    local bloom_boost = photo_realistic * (1 - pure.mod.day(0))
	ac.setGlareThreshold(0.0+(Bloom)*pure.mod.twilight(0.0+BloomN))
	ac.setGlareBloomLuminanceGamma(1.0+(Glare + bloom_boost * 0.25)*pure.mod.twilight(0.0+GlareN))
	ac.setSkySunMoonSizeMultiplier(1.5+sunsize+moonsize)
end
