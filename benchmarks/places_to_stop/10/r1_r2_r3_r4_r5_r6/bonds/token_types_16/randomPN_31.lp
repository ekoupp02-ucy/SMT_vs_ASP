%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t3,a11,a7).
ptarc(p0,t4,a15).
ptarc(p0,t4,a1).
ptarc(p0,t4,a6).
ptarc(p2,t0,a0).
ptarc(p2,t0,a1).
ptarcb(p2,t0,a2,a8).
ptarcb(p3,t2,a11,a7).
ptarcb(p5,t1,a1,a10).
ptarc(p8,t5,a1).
ptarc(p9,t6,a15).
tparcb(t0,p8,a2,a8).
tparcb(t0,p8,a1,a2).
tparc(t0,p7,a0).
tparcb(t1,p1,a1,a10).
tparcb(t2,p2,a11,a7).
tparcb(t3,p3,a11,a7).
tparc(t4,p9,a15).
tparcb(t4,p5,a1,a6).
tparc(t5,p1,a1).
tparc(t6,p4,a15).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a0,0).
holdsbonds(p0,a11,a7,0).
holdsbonds(p2,a2,a8,0).
holdsbonds(p5,a1,a10,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
