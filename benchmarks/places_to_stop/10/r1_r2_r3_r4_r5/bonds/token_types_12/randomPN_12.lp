%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t0,a4).
ptarc(p3,t2,a4).
ptarcb(p3,t2,a0,a2).
ptarc(p4,t3,a1).
ptarc(p4,t3,a11).
ptarc(p4,t3,a9).
ptarc(p4,t3,a3).
ptarc(p5,t4,a4).
ptarc(p7,t5,a9).
ptarc(p8,t6,a2).
ptarc(p9,t7,a4).
tparc(t0,p5,a4).
tparc(t1,p3,a2).
tparc(t2,p8,a4).
tparcb(t2,p8,a0,a2).
tparc(t3,p1,a1).
tparc(t3,p1,a11).
tparc(t3,p6,a9).
tparc(t3,p6,a3).
tparc(t4,p9,a4).
tparc(t5,p4,a9).
tparc(t6,p2,a2).
tparc(t7,p7,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a4,0).
holds(p4,a1,0).
holds(p4,a11,0).
holds(p4,a3,0).
holds(p4,a9,0).
holdsbonds(p3,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
