#ifndef TOON_SHADER_LAB_MATCAP_INCLUDED
#define TOON_SHADER_LAB_MATCAP_INCLUDED

// 부위 번호(_M.R)별 MatCap 반사. 툰 명암을 적용한 색 위에, 하이라이트와 발광을 더하기 전에 합성한다.
// 적용 영역은 _A.B × 부위별 알파 배율이다. 알파 배율 0인 부위는 바뀌지 않는다.
TEXTURE2D(_MatCapTex1);
TEXTURE2D(_MatCapTex2);
TEXTURE2D(_MatCapTex3);
TEXTURE2D(_MatCapTex4);
TEXTURE2D(_MatCapTex5);
// 구 좌표 가장자리에서 반대편 색이 섞이지 않도록 Clamp로 읽는다 (텍스처 임포트의 Wrap 설정과 무관).
SAMPLER(sampler_toon_linear_clamp);

struct ToonMatCapLayer
{
    half3 color;   // MatCap 텍스처 × 색조 × 색 배율
    half weight;   // _A.B × 알파 배율
    half blend;    // 0 알파 블렌드 / 1 더하기 / 2 오버레이
};

float2 GetMatCapUV(float3 normalWS)
{
    // 뷰 공간 노멀의 xy로 구 좌표를 만든다. 카메라가 돌아도 반사는 화면 기준으로 유지된다.
    float3 normalVS = mul((float3x3)UNITY_MATRIX_V, normalWS);
    return normalVS.xy * 0.5 + 0.5;
}

ToonMatCapLayer ReadMatCapLayer(float2 maskUV, float3 normalWS)
{
    int part = ReadPartIndex(maskUV);
    float2 uv = GetMatCapUV(normalWS);
    // 분기 안에서는 자동 밉 선택을 쓸 수 없으므로 부위에 해당하는 텍스처 하나만 LOD 0으로 읽는다.
    half3 tex; half4 tint; half colorScale; half alphaScale; half blend;
    if (part == 0)
    {
        tex = SAMPLE_TEXTURE2D_LOD(_MatCapTex1, sampler_toon_linear_clamp, uv, 0).rgb;
        tint = _MatCapTint1; colorScale = _MatCapColorScale1; alphaScale = _MatCapAlphaScale1; blend = _MatCapBlend1;
    }
    else if (part == 1)
    {
        tex = SAMPLE_TEXTURE2D_LOD(_MatCapTex2, sampler_toon_linear_clamp, uv, 0).rgb;
        tint = _MatCapTint2; colorScale = _MatCapColorScale2; alphaScale = _MatCapAlphaScale2; blend = _MatCapBlend2;
    }
    else if (part == 2)
    {
        tex = SAMPLE_TEXTURE2D_LOD(_MatCapTex3, sampler_toon_linear_clamp, uv, 0).rgb;
        tint = _MatCapTint3; colorScale = _MatCapColorScale3; alphaScale = _MatCapAlphaScale3; blend = _MatCapBlend3;
    }
    else if (part == 3)
    {
        tex = SAMPLE_TEXTURE2D_LOD(_MatCapTex4, sampler_toon_linear_clamp, uv, 0).rgb;
        tint = _MatCapTint4; colorScale = _MatCapColorScale4; alphaScale = _MatCapAlphaScale4; blend = _MatCapBlend4;
    }
    else
    {
        tex = SAMPLE_TEXTURE2D_LOD(_MatCapTex5, sampler_toon_linear_clamp, uv, 0).rgb;
        tint = _MatCapTint5; colorScale = _MatCapColorScale5; alphaScale = _MatCapAlphaScale5; blend = _MatCapBlend5;
    }

    ToonMatCapLayer layer;
    layer.color = tex * tint.rgb * max(colorScale, 0.0h);
    layer.weight = ReadMatCapMask(maskUV) * saturate(alphaScale);
    layer.blend = blend;
    return layer;
}

half3 BlendMatCap(half3 color, ToonMatCapLayer layer)
{
    if (layer.weight <= 0.0h)
        return color;
    // 알파 블렌드: MatCap 색 쪽으로 보간한다.
    if (layer.blend < 0.5h)
        return lerp(color, layer.color, layer.weight);
    // 더하기: 조명과 무관하게 MatCap 색을 더한다.
    if (layer.blend < 1.5h)
        return color + layer.color * layer.weight;
    // 오버레이: 0.5가 중립인 표준 식. 1을 넘는 HDR 값에서는 식이 뒤집히므로 0~1로 제한해 계산한다.
    half3 baseColor = saturate(color);
    half3 dark = 2.0h * baseColor * layer.color;
    half3 bright = 1.0h - 2.0h * (1.0h - baseColor) * (1.0h - layer.color);
    half3 overlay = lerp(dark, bright, step(0.5h, baseColor));
    return lerp(color, overlay, layer.weight);
}
#endif
