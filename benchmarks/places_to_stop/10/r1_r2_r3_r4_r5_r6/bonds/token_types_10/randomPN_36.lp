%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t5,a0).
ptarc(p0,t7,a4).
ptarcb(p3,t0,a2,a6).
ptarc(p4,t3,a3).
ptarc(p5,t6,a9).
ptarc(p6,t1,a9).
ptarc(p6,t1,a1).
ptarc(p6,t1,a7).
ptarc(p7,t4,a6).
ptarc(p8,t8,a7).
ptarc(p9,t9,a6).
tparcb(t0,p8,a2,a6).
tparcb(t1,p5,a1,a9).
tparc(t1,p8,a7).
tparc(t2,p3,a1).
tparc(t3,p1,a3).
tparc(t4,p9,a6).
tparc(t5,p6,a0).
tparc(t6,p7,a9).
tparc(t7,p6,a4).
tparc(t8,p2,a7).
tparc(t9,p4,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p4,a3,0).
holds(p5,a9,0).
holds(p6,a7,0).
holdsbonds(p3,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
