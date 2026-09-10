%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a14).
ptarc(p2,t1,a4).
ptarc(p3,t8,a15).
ptarc(p4,t4,a5).
ptarc(p5,t5,a5).
ptarc(p6,t0,a6).
ptarcb(p6,t0,a10,a15).
ptarc(p7,t6,a4).
ptarc(p8,t3,a5).
ptarc(p9,t2,a6).
tparc(t0,p3,a6).
tparcb(t0,p3,a10,a15).
tparc(t1,p7,a4).
tparc(t2,p2,a6).
tparc(t3,p4,a5).
tparc(t4,p5,a5).
tparc(t5,p6,a5).
tparc(t6,p1,a4).
tparc(t7,p8,a14).
tparc(t8,p9,a15).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p4,a5,0).
holds(p6,a6,0).
holdsbonds(p6,a10,a15,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
