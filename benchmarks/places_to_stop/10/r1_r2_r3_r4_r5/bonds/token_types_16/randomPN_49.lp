%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p3,t0,a1).
ptarc(p4,t2,a4).
ptarcb(p4,t2,a1,a2).
ptarc(p5,t3,a5).
ptarc(p6,t4,a4).
ptarc(p7,t5,a1).
ptarc(p8,t0,a4).
ptarc(p9,t6,a5).
tparc(t0,p6,a4).
tparc(t0,p7,a1).
tparc(t1,p5,a5).
tparc(t2,p8,a4).
tparcb(t2,p3,a1,a2).
tparc(t3,p9,a5).
tparc(t4,p2,a4).
tparc(t5,p1,a1).
tparc(t6,p4,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a4,0).
holdsbonds(p4,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
