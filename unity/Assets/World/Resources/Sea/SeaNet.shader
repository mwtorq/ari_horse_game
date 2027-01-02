// Under the sea in the realistic look (B1984): draws the moving net of sunlight into a small picture that the sun wears as
// its light cookie (World.SeaLight), so sand, rocks, houses and swimmers all catch the same light and shade still cuts it.
// Two copies of one traced net drift across each other, one turned a quarter, and only what both light up stays bright.
Shader "World/SeaNet"
{
    Properties
    {
        _MainTex ("Net", 2D) = "white" {}
        _Dim ("Light between the lines", Range(0, 1)) = 0.5
        _T ("Time", Float) = 0
    }
    SubShader
    {
        Pass
        {
            ZTest Always
            ZWrite Off
            Cull Off

            CGPROGRAM
            #pragma vertex vert_img
            #pragma fragment frag
            #include "UnityCG.cginc"                  // Graphics.Blit draws this, not the render pipeline

            sampler2D _MainTex;
            float _Dim, _T;

            half4 frag(v2f_img i) : SV_Target
            {
                float2 sway = 0.012 * float2(sin(_T * 0.43 + i.uv.y * 6.28319), cos(_T * 0.37 + i.uv.x * 6.28319));     // whole waves, so the picture still repeats
                half a = tex2D(_MainTex, i.uv + sway + _T * float2(0.011, 0.017)).r;
                half b = tex2D(_MainTex, float2(-i.uv.y, i.uv.x) - sway + _T * float2(-0.016, 0.009)).r;
                half m = pow(max(min(a, b), 0.0001), 0.4545);                        // the picture is read as a color, so take that curve off again
                half net = pow(saturate((m - 0.16) * 2.9), 1.25);                    // mean 0.30: SeaLight.NetMean
                return half4(lerp(_Dim, 1.0, net).xxx, 1);
            }
            ENDCG
        }
    }
}
