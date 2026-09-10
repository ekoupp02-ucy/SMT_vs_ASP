%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a8).
ptarc(p0,t6,a2).
ptarc(p2,t2,a6).
ptarc(p2,t2,a4).
ptarc(p2,t2,a9).
ptarc(p2,t4,a6).
ptarcb(p2,t4,a1,a9).
ptarc(p4,t1,a3).
ptarc(p4,t1,a4).
ptarc(p5,t0,a7).
ptarc(p6,t5,a4).
ptarc(p7,t7,a4).
ptarc(p8,t8,a8).
ptarc(p9,t9,a7).
tparc(t0,p9,a7).
tparc(t1,p1,a4).
tparc(t1,p3,a3).
tparc(t2,p3,a4).
tparcb(t2,p1,a6,a9).
tparc(t3,p8,a8).
tparcb(t4,p1,a1,a9).
tparcb(t4,p1,a1,a6).
tparc(t5,p7,a4).
tparc(t6,p6,a2).
tparc(t7,p5,a4).
tparc(t8,p4,a8).
tparc(t9,p2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p2,a4,0).
holds(p2,a6,0).
holds(p4,a3,0).
holds(p5,a7,0).
holdsbonds(p2,a1,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
