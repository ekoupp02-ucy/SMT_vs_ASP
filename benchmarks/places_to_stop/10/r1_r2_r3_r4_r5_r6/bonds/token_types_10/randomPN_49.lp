%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p0,t9,a4).
ptarc(p0,t10,a9).
ptarc(p2,t1,a9).
ptarcb(p3,t2,a0,a9).
ptarc(p3,t3,a2).
ptarc(p5,t4,a9).
ptarc(p6,t5,a1).
ptarc(p7,t7,a1).
ptarc(p8,t8,a9).
ptarc(p9,t0,a1).
tparc(t0,p6,a1).
tparc(t1,p3,a9).
tparcb(t2,p1,a0,a9).
tparc(t3,p3,a2).
tparc(t4,p8,a9).
tparc(t5,p7,a1).
tparc(t6,p6,a1).
tparc(t7,p2,a1).
tparc(t8,p4,a9).
tparc(t9,p6,a4).
tparc(t10,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a2,0).
holdsbonds(p3,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
