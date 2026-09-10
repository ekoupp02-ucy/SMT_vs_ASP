%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a9).
ptarc(p2,t0,a2).
ptarc(p2,t3,a2).
ptarc(p3,t2,a2).
ptarc(p4,t4,a9).
ptarcb(p4,t4,a8,a9).
ptarc(p5,t5,a0).
ptarc(p6,t6,a9).
ptarc(p7,t7,a2).
ptarc(p8,t8,a2).
ptarc(p9,t9,a0).
tparc(t0,p7,a2).
tparc(t1,p4,a9).
tparc(t2,p2,a2).
tparc(t3,p2,a2).
tparc(t4,p3,a9).
tparcb(t4,p3,a8,a9).
tparc(t5,p9,a0).
tparc(t6,p1,a9).
tparc(t7,p8,a2).
tparc(t8,p5,a2).
tparc(t9,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a2,0).
holds(p5,a0,0).
holdsbonds(p4,a8,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
