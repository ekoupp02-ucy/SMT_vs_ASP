%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a2).
ptarc(p2,t1,a12).
ptarc(p3,t3,a15).
ptarc(p4,t2,a0).
ptarc(p5,t4,a14).
ptarc(p6,t5,a0).
ptarcb(p6,t5,a0,a3).
ptarc(p7,t6,a12).
ptarc(p8,t8,a2).
ptarc(p9,t0,a14).
tparc(t0,p5,a14).
tparc(t1,p7,a12).
tparc(t2,p6,a0).
tparc(t3,p4,a15).
tparc(t4,p3,a14).
tparc(t5,p2,a0).
tparcb(t5,p2,a0,a3).
tparc(t6,p1,a12).
tparc(t7,p8,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a12,0).
holds(p3,a15,0).
holds(p5,a14,0).
holdsbonds(p6,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
