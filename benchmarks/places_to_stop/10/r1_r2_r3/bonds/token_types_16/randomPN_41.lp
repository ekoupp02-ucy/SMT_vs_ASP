%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a14).
ptarc(p2,t7,a14).
ptarc(p3,t1,a14).
ptarc(p4,t3,a15).
ptarc(p5,t4,a1).
ptarcb(p5,t4,a14,a7).
ptarc(p6,t5,a14).
ptarc(p7,t6,a14).
ptarc(p8,t0,a2).
ptarc(p9,t8,a14).
tparc(t0,p1,a2).
tparc(t1,p7,a14).
tparc(t2,p6,a14).
tparc(t3,p3,a15).
tparc(t4,p2,a1).
tparcb(t4,p2,a14,a7).
tparc(t5,p4,a14).
tparc(t6,p5,a14).
tparc(t7,p9,a14).
tparc(t8,p8,a14).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a15,0).
holds(p5,a1,0).
holds(p8,a2,0).
holdsbonds(p5,a14,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
