Shader "ToonShaderLab/Basic Toon"
{
    Properties
    {
        [MainTexture] _BaseMap("Base Texture", 2D) = "white" {}
        [MainColor] _BaseColor("Base Tint", Color) = (1,1,1,1)
        [ToggleUI] _DarkDetailEnabled("Dark Detail Color Correction", Float) = 0
        _DarkDetailColor("Dark Detail Color", Color) = (0.27,0.18,0.17,1)
        [ToggleUI] _RegionColorEnabled("Region Color Correction", Float) = 0
        [NoScaleOffset] _ColorRegionMask("Color Regions (R / G)", 2D) = "black" {}
        [HDR] _RegionTintR("Region R Tint", Color) = (1,1,1,1)
        [HDR] _RegionTintG("Region G Tint", Color) = (1,1,1,1)
        _RegionSaturationR("Region R Saturation", Range(0,2)) = 1
        _RegionSaturationG("Region G Saturation", Range(0,2)) = 1
        [ToggleUI] _LocalToneEnabled("Local Tone Refinement", Float) = 0
        [NoScaleOffset] _LocalToneMask("Local Tone (R Cheek / G Hair Depth / B Hair)", 2D) = "black" {}
        _CheekTint("Cheek Tint", Color) = (1,0.55,0.68,1)
        _CheekStrength("Cheek Strength", Range(0,1)) = 0
        [HDR] _HairDepthTint("Hair Depth Tint", Color) = (0.4,1.15,1.1,1)
        _HairDepthStrength("Hair Depth Strength", Range(0,1)) = 0
        _LitColor("Lit Tint", Color) = (1,1,1,1)
        _ShadowColor("Shadow Tint", Color) = (0.78,0.70,0.76,1)
        _ShadowStrength("Shadow Strength", Range(0,1)) = 1
        _ShadeThreshold("Shade Threshold", Range(-1,1)) = 0
        _ShadeSoftness("Shade Softness", Range(0.001,0.5)) = 0.05
        // 캐릭터에 들어오는 주 광원 밝기의 상한. 색조는 유지하고 최대 채널만 제한한다.
        _LightIntensityLimit("Light Intensity Limit", Range(0.1,8)) = 1.4
        [ToggleUI] _OutlineEnabled("Outline Enabled", Float) = 0
        _OutlineWidth("Outline Width (Pixels)", Range(0,5)) = 1
        _OutlineColor("Outline Color", Color) = (0.18,0.12,0.15,1)
        // 바탕색 외곽선. 기본은 꺼짐이며, 켜면 바탕색 × 부위별 외곽선 색 × 어둡기로 그린다.
        [Toggle(_OUTLINE_BASECOLOR_ON)] _OutlineUseBaseColor("Outline Use Base Color", Float) = 0
        _OutlineDarkness("Outline Darkness", Range(0,1)) = 0.3
        _OutlinePartColor1("Outline Color Part 1", Color) = (1,1,1,1)
        _OutlinePartColor2("Outline Color Part 2", Color) = (1,1,1,1)
        _OutlinePartColor3("Outline Color Part 3", Color) = (1,1,1,1)
        _OutlinePartColor4("Outline Color Part 4", Color) = (1,1,1,1)
        _OutlinePartColor5("Outline Color Part 5", Color) = (1,1,1,1)
        [ToggleUI] _HighlightEnabled("Highlight Enabled", Float) = 0
        [NoScaleOffset] _HighlightMask("Highlight Region (R)", 2D) = "black" {}
        [NoScaleOffset] _MaterialMask("Material Data (G Metallic / B Specular)", 2D) = "black" {}
        [NoScaleOffset] _SurfaceMask("Surface Data (G Smoothness)", 2D) = "black" {}
        _HighlightColor("Highlight Color", Color) = (1,1,1,1)
        _HighlightIntensity("Highlight Intensity", Range(0,8)) = 2
        _HighlightSmoothness("Highlight Smoothness Scale", Range(0,2)) = 1
        [ToggleUI] _EmissionEnabled("Surface Emission Enabled", Float) = 0
        [NoScaleOffset] _EmissionMask("Emission Region (R)", 2D) = "black" {}
        _SurfaceEmissionColor("Emission Tint", Color) = (1,1,1,1)
        _EmissionIntensity("Emission Intensity", Range(0,8)) = 1
        // MatCap 반사. 기본은 꺼짐이며, 부위별 알파 배율 0인 부위는 바뀌지 않는다.
        // 합성 방식: 0 알파 블렌드 / 1 더하기 / 2 오버레이. 부위 번호는 _M.R(255/176/128/80/0 → 1~5)이다.
        [Toggle(_MATCAP_ON)] _MatCapEnabled("MatCap Enabled", Float) = 0
        [NoScaleOffset] _MatCapTex1("MatCap Part 1", 2D) = "black" {}
        _MatCapTint1("MatCap Part 1 Tint", Color) = (1,1,1,1)
        [Enum(AlphaBlend,0,Add,1,Overlay,2)] _MatCapBlend1("MatCap Part 1 Blend", Float) = 0
        _MatCapColorScale1("MatCap Part 1 Color Scale", Range(0,4)) = 1
        _MatCapAlphaScale1("MatCap Part 1 Alpha Scale", Range(0,1)) = 0
        [NoScaleOffset] _MatCapTex2("MatCap Part 2", 2D) = "black" {}
        _MatCapTint2("MatCap Part 2 Tint", Color) = (1,1,1,1)
        [Enum(AlphaBlend,0,Add,1,Overlay,2)] _MatCapBlend2("MatCap Part 2 Blend", Float) = 0
        _MatCapColorScale2("MatCap Part 2 Color Scale", Range(0,4)) = 1
        _MatCapAlphaScale2("MatCap Part 2 Alpha Scale", Range(0,1)) = 0
        [NoScaleOffset] _MatCapTex3("MatCap Part 3", 2D) = "black" {}
        _MatCapTint3("MatCap Part 3 Tint", Color) = (1,1,1,1)
        [Enum(AlphaBlend,0,Add,1,Overlay,2)] _MatCapBlend3("MatCap Part 3 Blend", Float) = 0
        _MatCapColorScale3("MatCap Part 3 Color Scale", Range(0,4)) = 1
        _MatCapAlphaScale3("MatCap Part 3 Alpha Scale", Range(0,1)) = 0
        [NoScaleOffset] _MatCapTex4("MatCap Part 4", 2D) = "black" {}
        _MatCapTint4("MatCap Part 4 Tint", Color) = (1,1,1,1)
        [Enum(AlphaBlend,0,Add,1,Overlay,2)] _MatCapBlend4("MatCap Part 4 Blend", Float) = 0
        _MatCapColorScale4("MatCap Part 4 Color Scale", Range(0,4)) = 1
        _MatCapAlphaScale4("MatCap Part 4 Alpha Scale", Range(0,1)) = 0
        [NoScaleOffset] _MatCapTex5("MatCap Part 5", 2D) = "black" {}
        _MatCapTint5("MatCap Part 5 Tint", Color) = (1,1,1,1)
        [Enum(AlphaBlend,0,Add,1,Overlay,2)] _MatCapBlend5("MatCap Part 5 Blend", Float) = 0
        _MatCapColorScale5("MatCap Part 5 Color Scale", Range(0,4)) = 1
        _MatCapAlphaScale5("MatCap Part 5 Alpha Scale", Range(0,1)) = 0
        // 캐릭터 주변광. 기본은 꺼짐이며, 켜면 기본색 × 주변광 색을 명암 결과에 더한다 (어두운 색에서 상대적으로 크게 보인다).
        [Toggle(_CHARACTER_AMBIENT_ON)] _CharacterAmbientEnabled("Character Ambient Enabled", Float) = 0
        _CharacterAmbientColor("Character Ambient Color", Color) = (0.25,0.3,0.45,1)
        // 부위별 2단 그림자색. 기본은 꺼짐이며, 꺼져 있으면 기존 _ShadowColor / _ShadowStrength를 쓴다.
        [Toggle(_PART_SHADING_ON)] _PartShadingEnabled("Part Shading Enabled", Float) = 0
        [NoScaleOffset] _NormalDataMap("N (RG Normal / B Shadow Bias)", 2D) = "gray" {}
        _ShadowBiasScale("Shadow Bias Scale", Range(0,2)) = 1
        _ShallowWidth("Shallow Width", Range(0,1)) = 0.33
        _ShallowColor1("Shallow Color Part 1", Color) = (0.9,0.9,0.9,1)
        _PartShadowColor1("Shadow Color Part 1", Color) = (0.8,0.8,0.8,1)
        _ShallowColor2("Shallow Color Part 2", Color) = (0.9,0.9,0.9,1)
        _PartShadowColor2("Shadow Color Part 2", Color) = (0.8,0.8,0.8,1)
        _ShallowColor3("Shallow Color Part 3", Color) = (0.9,0.9,0.9,1)
        _PartShadowColor3("Shadow Color Part 3", Color) = (0.8,0.8,0.8,1)
        _ShallowColor4("Shallow Color Part 4", Color) = (0.9,0.9,0.9,1)
        _PartShadowColor4("Shadow Color Part 4", Color) = (0.8,0.8,0.8,1)
        _ShallowColor5("Shallow Color Part 5", Color) = (0.9,0.9,0.9,1)
        _PartShadowColor5("Shadow Color Part 5", Color) = (0.8,0.8,0.8,1)
        // 노멀맵(_NormalDataMap의 RG). 기본은 꺼짐이며 명암·하이라이트용과 MatCap용 강도를 나눈다. 외곽선·DepthNormals는 기하 노멀을 쓴다.
        [Toggle(_NORMAL_DATA_ON)] _NormalDataEnabled("Normal Data Enabled", Float) = 0
        _NormalShadingStrength("Normal Shading Strength", Range(0,2)) = 1
        _NormalMatCapStrength("Normal MatCap Strength", Range(0,2)) = 1
        [ToggleUI] _NormalFlipGreen("Normal Flip Green", Float) = 0
        // 표시 모드 번호 0~14 (0 최종, 1 기본색, 2 명암, 3~7 하이라이트 데이터, 8~9 발광, 10 부위 번호, 11 MatCap 마스크, 12 MatCap만, 13 그림자 보정값 N.B, 14 최종 노멀)는 기존 머티리얼과의 호환성을 위해 유지한다.
        _DisplayMode("Display Mode", Float) = 0
        [Enum(UnityEngine.Rendering.CullMode)] _Cull("Cull Mode", Float) = 2
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry" }
        LOD 100
        Cull [_Cull]
        ZWrite On
        ZTest LEqual

        Pass
        {
            Name "BasicToonForward"
            Tags { "LightMode"="UniversalForwardOnly" }
            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex ToonVertex
            #pragma fragment ToonFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fog
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma shader_feature_local_fragment _MATCAP_ON
            #pragma shader_feature_local_fragment _PART_SHADING_ON
            #pragma shader_feature_local_fragment _CHARACTER_AMBIENT_ON
            // 정점 단계에서 탄젠트를 넘겨야 하므로 fragment 전용이 아니다.
            #pragma shader_feature_local _NORMAL_DATA_ON
            #include "BasicToonInput.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "BasicToonHighlight.hlsl"
            #include "BasicToonMatCap.hlsl"

            half4 ToonFragment(ToonVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);

                // 1. UV로 기본 색을 읽는다. 원본 UV의 데이터 마스크는 별도로 읽는다.
                half3 baseColor = ReadBaseColor(input.uv, input.maskUV);
                if (_DisplayMode > 0.5 && _DisplayMode < 1.5)
                    return half4(baseColor, 1);

                // 2. 월드 공간의 표면 방향과 주 방향광 방향을 비교한다.
                Light mainLight = GetMainLight();
                // 확산광과 하이라이트 모두 상한을 적용한 광원색을 쓴다.
                half3 lightColor = GetCharacterLightColor(mainLight.color) * mainLight.distanceAttenuation;
                float3 normalWS = NormalizeNormalPerPixel(input.normalWS);
                // 노멀맵을 켜면 명암·하이라이트와 MatCap이 강도를 따로 적용한 노멀을 쓴다.
                #if defined(_NORMAL_DATA_ON)
                    float3 matCapNormalWS = ApplyNormalData(normalWS, input.tangentWS, input.maskUV, _NormalMatCapStrength);
                    // 명암 강도 0이면 기하 노멀을 그대로 써서 명암·하이라이트를 노멀맵 OFF와 같게 둔다.
                    if (_NormalShadingStrength > 0.0)
                        normalWS = ApplyNormalData(normalWS, input.tangentWS, input.maskUV, _NormalShadingStrength);
                #else
                    float3 matCapNormalWS = normalWS;
                #endif
                float3 lightDirectionWS = SafeNormalize(mainLight.direction);
                half lightBand = EvaluateLightBand(normalWS, lightDirectionWS);
                if (_DisplayMode > 1.5 && _DisplayMode < 2.5)
                    return half4(lightBand.xxx, 1);
                // 부위 번호(_M.R)와 MatCap 마스크(_A.B) 확인용. MatCap 사용 여부와 무관하게 표시한다.
                if (_DisplayMode > 9.5 && _DisplayMode < 10.5)
                    return half4(GetPartDebugColor(ReadPartIndex(input.maskUV)), 1);
                if (_DisplayMode > 10.5 && _DisplayMode < 11.5)
                    return half4(ReadMatCapMask(input.maskUV).xxx, 1);
                if (_DisplayMode > 12.5 && _DisplayMode < 13.5)
                    return half4(ReadShadowBias(input.maskUV).xxx, 1);
                // 명암·하이라이트에 쓰는 최종 노멀(월드 공간)을 0~1 색으로 표시한다.
                if (_DisplayMode > 13.5 && _DisplayMode < 14.5)
                    return half4(normalWS * 0.5 + 0.5, 1);

                // 눈과 의상을 제외한 전용 마스크로 볼 색과 머리카락 음영 깊이만 조정한다.
                // lightBand 자체와 금속 하이라이트/발광 계산은 변경하지 않는다.
                if (_LocalToneEnabled > 0.5)
                {
                    half3 toneMask = saturate(SAMPLE_TEXTURE2D(_LocalToneMask, sampler_LocalToneMask, input.maskUV).rgb);
                    baseColor *= lerp(1.0h, _CheekTint.rgb, toneMask.r * saturate(_CheekStrength));
                    half hairDepth = max(toneMask.g, toneMask.b * (1.0h - lightBand));
                    baseColor *= lerp(1.0h, _HairDepthTint.rgb, hairDepth * saturate(_HairDepthStrength));
                }

                half3 highlight = 0;
                if (_HighlightEnabled > 0.5 || (_DisplayMode > 2.5 && _DisplayMode < 7.5))
                {
                    ToonHighlightData data = ReadHighlightData(input.maskUV);
                    if (_DisplayMode > 2.5 && _DisplayMode < 3.5)
                        return half4(data.region.xxx, 1);
                    if (_DisplayMode > 3.5 && _DisplayMode < 4.5)
                        return half4(data.metallic.xxx, 1);
                    if (_DisplayMode > 4.5 && _DisplayMode < 5.5)
                        return half4(data.specularMask.xxx, 1);
                    if (_DisplayMode > 5.5 && _DisplayMode < 6.5)
                        return half4(data.smoothness.xxx, 1);
                    float3 viewDirectionWS = GetWorldSpaceNormalizeViewDir(input.positionWS);
                    highlight = EvaluateToonHighlight(data, normalWS, lightDirectionWS, viewDirectionWS, lightBand)
                        * lightColor;
                }
                if (_DisplayMode > 6.5 && _DisplayMode < 7.5)
                    return half4(highlight, 1);

                // 원본 UV0의 전용 마스크와 기본색으로 표면 발광을 계산한다.
                // 조명·금속성·툰 명암과 독립적인 가산 항이며 주변에 빛을 투사하지 않는다.
                half3 emission = 0;
                if (_EmissionEnabled > 0.5 || (_DisplayMode > 7.5 && _DisplayMode < 9.5))
                {
                    half region = saturate(SAMPLE_TEXTURE2D(_EmissionMask, sampler_EmissionMask, input.maskUV).r);
                    if (_DisplayMode > 7.5 && _DisplayMode < 8.5)
                        return half4(region.xxx, 1);
                    if (_EmissionEnabled > 0.5)
                    {
                        half3 emissionBase = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, input.maskUV).rgb * _BaseColor.rgb;
                        emission = emissionBase * _SurfaceEmissionColor.rgb * (region * max(_EmissionIntensity, 0.0));
                    }
                }
                if (_DisplayMode > 8.5 && _DisplayMode < 9.5)
                    return half4(emission, 1);

                // 3. 경계 위치는 유지하고 머티리얼별로 그림자색의 반영량을 조절한다.
                // 강도 0은 밝은 영역 색, 강도 1은 기존 툰 명암과 같다.
                // 실시간 그림자 수신, 추가 광원, 환경 반사, GI는 아직 계산하지 않는다.
                #if defined(_PART_SHADING_ON)
                    // 부위별 밝음 / 얕은 그림자 / 그림자 3구간. N.B로 경계를 보정한다.
                    half3 toonTint = EvaluatePartShadeTint(normalWS, lightDirectionWS, input.maskUV);
                #else
                    half shadowAmount = (1.0h - lightBand) * saturate(_ShadowStrength);
                    half3 toonTint = lerp(_LitColor.rgb, _ShadowColor.rgb, shadowAmount);
                #endif
                half3 color = baseColor * toonTint * lightColor;
                #if defined(_CHARACTER_AMBIENT_ON)
                    // 주 광원과 무관한 주변광. 광원 상한과 별개이며 하이라이트·발광에는 더하지 않는다.
                    color += baseColor * _CharacterAmbientColor.rgb;
                #endif
                // 4. MatCap 반사는 툰 명암 결과 위에 합성하고, 하이라이트와 발광은 그 뒤에 더한다.
                #if defined(_MATCAP_ON)
                    ToonMatCapLayer matCap = ReadMatCapLayer(input.maskUV, matCapNormalWS);
                    if (_DisplayMode > 11.5 && _DisplayMode < 12.5)
                        return half4(matCap.color * matCap.weight, 1);
                    color = BlendMatCap(color, matCap);
                #else
                    if (_DisplayMode > 11.5 && _DisplayMode < 12.5)
                        return half4(0, 0, 0, 1);
                #endif
                color += highlight;
                color += emission;
                color = MixFog(color, input.fogFactor);
                return half4(color, 1);
            }
            ENDHLSL
        }

        // Render Objects가 ToonOutline 태그를 선택하여 불투명 표면 다음에 그린다.
        Pass
        {
            Name "ToonOutline"
            Tags { "LightMode"="ToonOutline" }
            Cull Front
            // 뒤에 그리는 Skybox가 외곽선을 덮지 않도록 깊이도 기록한다.
            ZWrite On
            ZTest LEqual
            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex ToonOutlineVertex
            #pragma fragment ToonOutlineFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fog
            #pragma shader_feature_local _OUTLINE_BASECOLOR_ON
            #include "BasicToonOutline.hlsl"
            ENDHLSL
        }

        // URP가 깊이와 표면 방향을 요청할 때도 같은 메시가 기록되도록 한다.
        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode"="DepthOnly" }
            ColorMask R
            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex ToonVertex
            #pragma fragment ToonDepthFragment
            #pragma multi_compile_instancing
            #include "BasicToonInput.hlsl"
            half ToonDepthFragment(ToonVaryings input) : SV_Target { return input.positionCS.z; }
            ENDHLSL
        }
        Pass
        {
            Name "DepthNormals"
            Tags { "LightMode"="DepthNormalsOnly" }
            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex ToonVertex
            #pragma fragment ToonNormalsFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT
            #include "BasicToonInput.hlsl"
            half4 ToonNormalsFragment(ToonVaryings input) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input);
                float3 normalWS = NormalizeNormalPerPixel(input.normalWS);
                #if defined(_GBUFFER_NORMALS_OCT)
                    float2 octNormal = PackNormalOctQuadEncode(normalWS);
                    return half4(PackFloat2To888(saturate(octNormal * 0.5 + 0.5)), 0);
                #else
                    return half4(normalWS, 0);
                #endif
            }
            ENDHLSL
        }
        // 바닥 등 다른 물체에 드리우는 그림자는 URP의 표준 패스를 사용한다.
        // 캐릭터가 그림자를 받는 계산과는 별개다. 이 셰이더는 현재 불투명 표면 전용이다.
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            ColorMask 0
            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex ShadowPassVertex
            #pragma fragment ShadowPassFragment
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #include "BasicToonInput.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/Shaders/ShadowCasterPass.hlsl"
            ENDHLSL
        }
    }
    CustomEditor "ToonShaderLab.Editor.BasicToonShaderGUI"
    FallBack Off
}
