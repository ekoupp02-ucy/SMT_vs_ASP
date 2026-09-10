%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a9).
ptarc(p3,t6,a9).
ptarc(p4,t5,a4).
ptarc(p5,t4,a1).
ptarc(p6,t2,a4).
ptarc(p7,t3,a4).
ptarcb(p7,t3,a1,a7).
ptarc(p8,t7,a1).
ptarc(p9,t8,a9).
tparc(t0,p9,a9).
tparc(t1,p5,a1).
tparc(t2,p1,a4).
tparc(t3,p4,a4).
tparcb(t3,p4,a1,a7).
tparc(t4,p8,a1).
tparc(t5,p6,a4).
tparc(t6,p7,a9).
tparc(t7,p2,a1).
tparc(t8,p3,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p4,a4,0).
holdsbonds(p7,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
