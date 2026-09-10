%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a15).
ptarc(p3,t6,a10).
ptarc(p4,t3,a15).
ptarc(p5,t1,a10).
ptarc(p6,t4,a12).
ptarcb(p6,t4,a14,a15).
ptarc(p8,t5,a10).
ptarc(p9,t0,a13).
ptarc(p9,t0,a14).
ptarc(p9,t0,a0).
tparc(t0,p2,a0).
tparc(t0,p2,a14).
tparc(t0,p6,a13).
tparc(t1,p8,a10).
tparc(t2,p4,a15).
tparc(t3,p5,a15).
tparc(t4,p7,a12).
tparcb(t4,p1,a14,a15).
tparc(t5,p3,a10).
tparc(t6,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a10,0).
holds(p6,a12,0).
holds(p9,a0,0).
holds(p9,a13,0).
holdsbonds(p6,a14,a15,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
