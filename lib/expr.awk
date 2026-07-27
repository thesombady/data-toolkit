BEGIN {
  pi = 3.1415926535897932384626433832795
  e  = 2.7182818284590452353602874713527
}
function sq(x)        { return x*x }
function cube(x)      { return x*x*x }
function pow(x,y)     { return x^y }
function norm2(x,y)   { return sqrt(x*x + y*y) }
function norm3(x,y,z) { return sqrt(x*x + y*y + z*z) }
function rad2deg(x)   { return x*180/pi }
function deg2rad(x)   { return x*pi/180 }
function step(x)      { return x < 0 ? 0 : 1 }
function clip(x,a,b)  { return x < a ? a : (x > b ? b : x) }
function sign(x)      { return (x > 0) - (x < 0) }
function log10(x)     { return log(x) / log(10) }
