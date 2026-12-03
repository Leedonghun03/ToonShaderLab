#ifndef TOON_SHADER_LAB_BASIC_INPUT_INCLUDED
#define TOON_SHADER_LAB_BASIC_INPUT_INCLUDED

#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

TEXTURE2D(_BaseMap);
SAMPLER(sampler_BaseMap);
TEXTURE2D(_HighlightMask);
SAMPLER(sampler_HighlightMask);
TEXTURE2D(_MaterialMask);
SAMPLER(sampler_MaterialMask);
TEXTURE2D(_SurfaceMask);
SAMPLER(sampler_SurfaceMask);
TEXTURE2D(_EmissionMask);
SAMPLER(sampler_EmissionMask);
TEXTURE2D(_ColorRegionMask);
SAMPLER(sampler_ColorRegionMask);
TEXTURE2D(_LocalToneMask);
SAMPLER(sampler_LocalToneMask);
// 부위 번호 판독용 인라인 샘플러. 선형 필터로 읽으면 부위 경계에서 중간값이 섞인다.
SAMPLER(sampler_toon_point_clamp);
// 원본 N 텍스처(RG 노멀 / B 그림자 경계 보정). sRGB를 끈 데이터 텍스처로 읽는다.
TEXTURE2D(_NormalDataMap);
SAMPLER(sampler_NormalDataMap);

// 모든 패스가 같은 배치를 사용하여 SRP Batcher와 호환되도록 한다.
CBUFFER_START(UnityPerMaterial)
    float4 _BaseMap_ST;
    half4 _BaseColor;
    half4 _DarkDetailColor;
    float _DarkDetailEnabled;
    float _RegionColorEnabled;
    half4 _RegionTintR;
    half4 _RegionTintG;
    float _RegionSaturationR;
    float _RegionSaturationG;
    float _LocalToneEnabled;
    half4 _CheekTint;
    half4 _HairDepthTint;
    float _CheekStrength;
    float _HairDepthStrength;
    half4 _LitColor;
    half4 _ShadowColor;
    half4 _OutlineColor;
    half4 _HighlightColor;
    float _ShadowStrength;
    float _ShadeThreshold;
    float _ShadeSoftness;
    float _LightIntensityLimit;
    float _OutlineEnabled;
    float _OutlineWidth;
    float _DisplayMode;
    float _Cull;
    float _HighlightEnabled;
    float _HighlightIntensity;
    float _HighlightSmoothness;
    float _EmissionEnabled;
    float _EmissionIntensity;
    half4 _SurfaceEmissionColor;
    // MatCap: 부위 번호(_M.R) 1~5별 텍스처 색조 / 합성 방식 / 색 배율 / 알파 배율
    float _MatCapEnabled;
    half4 _MatCapTint1;
    half4 _MatCapTint2;
    half4 _MatCapTint3;
    half4 _MatCapTint4;
    half4 _MatCapTint5;
    float _MatCapBlend1;
    float _MatCapBlend2;
    float _MatCapBlend3;
    float _MatCapBlend4;
    float _MatCapBlend5;
    float _MatCapColorScale1;
    float _MatCapColorScale2;
    float _MatCapColorScale3;
    float _MatCapColorScale4;
    float _MatCapColorScale5;
    float _MatCapAlphaScale1;
    float _MatCapAlphaScale2;
    float _MatCapAlphaScale3;
    float _MatCapAlphaScale4;
    float _MatCapAlphaScale5;
    // 부위별 2단 그림자: 부위 번호(_M.R) 1~5별 얕은 그림자색 / 그림자색, N.B 경계 보정
    float _PartShadingEnabled;
    float _ShadowBiasScale;
    float _ShallowWidth;
    half4 _ShallowColor1;
    half4 _ShallowColor2;
    half4 _ShallowColor3;
    half4 _ShallowColor4;
    half4 _ShallowColor5;
    half4 _PartShadowColor1;
    half4 _PartShadowColor2;
    half4 _PartShadowColor3;
    half4 _PartShadowColor4;
    half4 _PartShadowColor5;
    // 바탕색 외곽선: 부위별 외곽선 색과 어둡기
    float _OutlineUseBaseColor;
    float _OutlineDarkness;
    half4 _OutlinePartColor1;
    half4 _OutlinePartColor2;
    half4 _OutlinePartColor3;
    half4 _OutlinePartColor4;
    half4 _OutlinePartColor5;
    // 캐릭터 주변광
    float _CharacterAmbientEnabled;
    half4 _CharacterAmbientColor;
    // 노멀맵(N.RG): 명암·하이라이트용 강도 / MatCap용 강도 / 녹색 반전
    float _NormalDataEnabled;
    float _NormalShadingStrength;
    float _NormalMatCapStrength;
    float _NormalFlipGreen;
CBUFFER_END

struct ToonAttributes
{
    float4 positionOS : POSITION;
    float3 normalOS : NORMAL;
    float2 uv : TEXCOORD0;
    // 노멀맵을 켠 전방 패스에서만 탄젠트를 받는다. 외곽선·깊이 패스는 키워드가 없어 기하 노멀만 쓴다.
    #if defined(_NORMAL_DATA_ON)
    float4 tangentOS : TANGENT;
    #endif
    UNITY_VERTEX_INPUT_INSTANCE_ID
};
struct ToonVaryings
{
    float4 positionCS : SV_POSITION;
    float2 uv : TEXCOORD0;
    float3 normalWS : TEXCOORD1;
    half fogFactor : TEXCOORD2;
    float3 positionWS : TEXCOORD3;
    float2 maskUV : TEXCOORD4;
    #if defined(_NORMAL_DATA_ON)
    float4 tangentWS : TEXCOORD5;
    #endif
    UNITY_VERTEX_INPUT_INSTANCE_ID
    UNITY_VERTEX_OUTPUT_STEREO
};

ToonVaryings ToonVertex(ToonAttributes input)
{
    ToonVaryings output = (ToonVaryings)0;
    UNITY_SETUP_INSTANCE_ID(input);
    UNITY_TRANSFER_INSTANCE_ID(input, output);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
    output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
    output.normalWS = TransformObjectToWorldNormal(input.normalOS);
    #if defined(_NORMAL_DATA_ON)
    output.tangentWS = float4(TransformObjectToWorldDir(input.tangentOS.xyz), input.tangentOS.w * GetOddNegativeScale());
    #endif
    output.uv = TRANSFORM_TEX(input.uv, _BaseMap);
    output.fogFactor = ComputeFogFactor(output.positionCS.z);
    output.positionWS = TransformObjectToWorld(input.positionOS.xyz);
    // 재질 데이터와 부위 마스크는 기본색의 타일링과 독립적인 원본 UV0를 사용한다.
    output.maskUV = input.uv;
    return output;
}

half3 ReadBaseColor(float2 uv, float2 maskUV)
{
    half3 albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, uv).rgb;
    // 선택한 머티리얼의 검정 디테일만 보정한다. 불투명한 속눈썹을 알파로 제거하지 않는다.
    // 0.02는 선형 색 공간의 경계이며, 필터링된 가장자리에서 부드럽게 원래 색으로 돌아간다.
    if (_DarkDetailEnabled > 0.5)
    {
        half peakChannel = max(albedo.r, max(albedo.g, albedo.b));
        half detailMask = 1.0h - smoothstep(0.0h, 0.02h, peakChannel);
        albedo = lerp(albedo, _DarkDetailColor.rgb, detailMask);
    }
    // 원본의 명암과 디테일을 유지하면서 지정한 UV 영역의 기본색만 보정한다.
    // 기본값은 꺼짐이며 눈/속눈썹 등 공유 텍스처의 다른 머티리얼에 영향을 주지 않는다.
    if (_RegionColorEnabled > 0.5)
    {
        half2 region = saturate(SAMPLE_TEXTURE2D(_ColorRegionMask, sampler_ColorRegionMask, maskUV).rg);
        half luminance = dot(albedo, half3(0.2126h, 0.7152h, 0.0722h));
        half3 tintR = max(0, lerp(luminance.xxx, albedo, _RegionSaturationR)) * _RegionTintR.rgb;
        half3 tintG = max(0, lerp(luminance.xxx, albedo, _RegionSaturationG)) * _RegionTintG.rgb;
        albedo = lerp(albedo, tintR, region.r);
        albedo = lerp(albedo, tintG, region.g);
    }
    return albedo * _BaseColor.rgb;
}

// 광원의 색조는 유지하고 밝기만 상한으로 제한한다.
// 최대 채널이 상한 이하이면 광원색을 그대로 쓰고, 넘으면 세 채널을 같은 비율로 줄인다.
half3 GetCharacterLightColor(half3 lightColor)
{
    half peak = max(lightColor.r, max(lightColor.g, lightColor.b));
    return lightColor * (min(peak, (half)_LightIntensityLimit) / max(peak, 1e-4h));
}

// _M.R의 5단계 값(255 / 176 / 128 / 80 / 0)을 부위 인덱스 0~4(부위 번호 1~5)로 바꾼다.
// _M은 sRGB를 끈 무압축 텍스처라 값이 그대로 들어온다. 밉 경계에서 값이 섞이지 않도록 LOD 0을 읽는다.
int ReadPartIndex(float2 uv)
{
    half id = SAMPLE_TEXTURE2D_LOD(_MaterialMask, sampler_toon_point_clamp, uv, 0).r;
    return 4 - (int)min(floor(id * 5.0h), 4.0h);
}

// 표시 모드 10에서 부위 번호 1~5를 빨강 / 노랑 / 초록 / 파랑 / 자홍으로 표시한다.
half3 GetPartDebugColor(int part)
{
    if (part == 0) return half3(1, 0, 0);
    if (part == 1) return half3(1, 1, 0);
    if (part == 2) return half3(0, 1, 0);
    if (part == 3) return half3(0, 0.35h, 1);
    return half3(1, 0, 1);
}

// MatCap 적용 영역은 _A(표면 마스크)의 B 채널이다.
half ReadMatCapMask(float2 uv)
{
    return saturate(SAMPLE_TEXTURE2D(_SurfaceMask, sampler_SurfaceMask, uv).b);
}

half EvaluateLightBand(float3 normalWS, float3 lightDirectionWS)
{
    // 내적 범위는 -1~1이다. 기준을 올리면 어두운 영역이 넓어진다.
    float ndotl = dot(normalWS, lightDirectionWS);
    // 경계 폭이 0일 때 smoothstep의 두 끝값이 같아지는 상황을 방지한다.
    float width = max(_ShadeSoftness, 0.001);
    return smoothstep(_ShadeThreshold - width, _ShadeThreshold + width, ndotl);
}

// N.B: 0.5가 중립이며, 밝으면 밝은 쪽으로, 어두우면 그림자 쪽으로 경계를 민다.
half ReadShadowBias(float2 uv)
{
    return SAMPLE_TEXTURE2D(_NormalDataMap, sampler_NormalDataMap, uv).b;
}

// 부위 인덱스 0~4의 얕은 그림자색과 그림자색
void GetPartShadeColors(int part, out half3 shallowColor, out half3 shadowColor)
{
    shallowColor = _ShallowColor5.rgb;
    shadowColor = _PartShadowColor5.rgb;
    if (part == 0) { shallowColor = _ShallowColor1.rgb; shadowColor = _PartShadowColor1.rgb; }
    else if (part == 1) { shallowColor = _ShallowColor2.rgb; shadowColor = _PartShadowColor2.rgb; }
    else if (part == 2) { shallowColor = _ShallowColor3.rgb; shadowColor = _PartShadowColor3.rgb; }
    else if (part == 3) { shallowColor = _ShallowColor4.rgb; shadowColor = _PartShadowColor4.rgb; }
}

// 경계 두 개로 밝음 / 얕은 그림자 / 그림자 3구간을 나눈다.
// 첫 경계는 기존 _ShadeThreshold, 둘째 경계는 그보다 _ShallowWidth만큼 어두운 쪽이다.
half3 EvaluatePartShadeTint(float3 normalWS, float3 lightDirectionWS, float2 maskUV)
{
    float ndotl = dot(normalWS, lightDirectionWS);
    float d = ndotl + (ReadShadowBias(maskUV) - 0.5) * 2.0 * _ShadowBiasScale;
    float s = max(_ShadeSoftness, 0.001);
    float toShallow = smoothstep(_ShadeThreshold - s, _ShadeThreshold + s, d);
    float toShadow = smoothstep(_ShadeThreshold - _ShallowWidth - s, _ShadeThreshold - _ShallowWidth + s, d);
    half3 shallowColor;
    half3 shadowColor;
    GetPartShadeColors(ReadPartIndex(maskUV), shallowColor, shadowColor);
    return lerp(shadowColor, lerp(shallowColor, _LitColor.rgb, toShallow), toShadow);
}

// N.RG를 접선 공간 노멀로 복원한다. 강도는 XY에만 곱하고 Z는 단위 길이로 다시 계산한다.
half3 ReadNormalDataTS(float2 uv, half strength)
{
    half2 xy = SAMPLE_TEXTURE2D(_NormalDataMap, sampler_NormalDataMap, uv).rg * 2.0h - 1.0h;
    xy.y = (_NormalFlipGreen > 0.5) ? -xy.y : xy.y;
    xy *= strength;
    return half3(xy, sqrt(saturate(1.0h - dot(xy, xy))));
}

#if defined(_NORMAL_DATA_ON)
// 기하 노멀(정규화됨)과 탄젠트로 접선 공간 노멀을 월드 공간으로 바꾼다.
float3 ApplyNormalData(float3 normalWS, float4 tangentWS, float2 uv, half strength)
{
    float3 t = normalize(tangentWS.xyz - normalWS * dot(tangentWS.xyz, normalWS));
    float3 b = cross(normalWS, t) * tangentWS.w;
    half3 ts = ReadNormalDataTS(uv, strength);
    return normalize(t * ts.x + b * ts.y + normalWS * ts.z);
}
#endif
#endif
