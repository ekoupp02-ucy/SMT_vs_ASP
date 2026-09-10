%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t6,a2).
ptarc(p3,t2,a2).
ptarc(p4,t3,a0).
ptarc(p4,t3,a4).
ptarc(p4,t3,a13).
ptarcb(p4,t3,a1,a8).
ptarc(p6,t4,a1).
ptarc(p7,t5,a13).
ptarc(p8,t0,a1).
tparc(t0,p6,a1).
tparc(t1,p3,a2).
tparc(t2,p2,a2).
tparc(t3,p1,a4).
tparc(t3,p7,a13).
tparcb(t3,p7,a1,a8).
tparc(t3,p9,a0).
tparc(t4,p4,a1).
tparc(t5,p5,a13).
tparc(t6,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p4,a0,0).
holds(p4,a13,0).
holds(p4,a4,0).
holdsbonds(p4,a1,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
