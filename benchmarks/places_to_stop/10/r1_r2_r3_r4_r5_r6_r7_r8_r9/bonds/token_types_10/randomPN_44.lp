%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p2,t0,a5).
ptarc(p2,t3,a6).
ptarcb(p2,t3,a2,a5).
ptarc(p3,t1,a2).
ptarc(p3,t6,a4).
ptarc(p4,t8,a5).
ptarc(p5,t4,a6).
ptarc(p6,t0,a1).
ptarc(p7,t7,a5).
ptarc(p8,t5,a9).
ptarc(p8,t5,a1).
ptarc(p8,t5,a2).
ptarc(p9,t9,a2).
tparcb(t0,p7,a1,a5).
tparc(t1,p2,a2).
tparc(t2,p3,a4).
tparc(t3,p2,a6).
tparcb(t3,p2,a2,a5).
tparc(t4,p1,a6).
tparc(t5,p6,a1).
tparc(t5,p9,a2).
tparc(t5,p9,a9).
tparc(t6,p3,a4).
tparc(t7,p4,a5).
tparc(t8,p8,a5).
tparc(t9,p5,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a6,0).
holds(p6,a1,0).
holds(p8,a9,0).
holdsbonds(p2,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
