%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t2,a1).
ptarc(p2,t3,a8).
ptarc(p3,t1,a5).
ptarc(p4,t1,a2).
ptarc(p5,t5,a2).
ptarcb(p6,t0,a8,a9).
ptarc(p6,t8,a11).
ptarc(p7,t6,a8).
ptarc(p8,t7,a9).
ptarc(p9,t9,a11).
tparcb(t0,p8,a8,a9).
tparcb(t1,p1,a2,a5).
tparc(t2,p2,a1).
tparc(t3,p4,a8).
tparc(t4,p5,a2).
tparc(t5,p9,a2).
tparc(t6,p3,a8).
tparc(t7,p2,a9).
tparc(t8,p9,a11).
tparc(t9,p6,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a1,0).
holds(p3,a5,0).
holds(p6,a11,0).
holdsbonds(p6,a8,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
