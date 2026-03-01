varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec3 v_vNormal;

void main()
{
    vec3 n = normalize(v_vNormal);
    
    float brightness;
	
    if (n.z > 0.05) { 
        brightness = 1.0;
    } else if (n.z < -0.7) { 
        brightness = 0.4;
    } else {
        brightness = 0.85;
    }
    
    vec4 texColor = texture2D(gm_BaseTexture, v_vTexcoord);
    
    if (texColor.a < 0.5) discard;
    
    gl_FragColor = v_vColour * texColor * vec4(vec3(brightness), 1.0);
}