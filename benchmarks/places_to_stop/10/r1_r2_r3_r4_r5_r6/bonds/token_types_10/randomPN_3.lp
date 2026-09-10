%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p0,t7,a4).
ptarc(p2,t4,a4).
ptarc(p4,t3,a4).
ptarc(p5,t1,a8).
ptarc(p5,t1,a2).
ptarc(p5,t1,a6).
ptarc(p5,t8,a4).
ptarcb(p6,t2,a2,a6).
ptarc(p7,t0,a4).
ptarc(p8,t5,a8).
ptarc(p8,t5,a4).
ptarc(p8,t5,a2).
ptarc(p9,t9,a4).
tparc(t0,p4,a4).
tparc(t1,p3,a6).
tparc(t1,p6,a8).
tparc(t1,p6,a2).
tparcb(t2,p1,a2,a6).
tparc(t3,p2,a4).
tparc(t4,p9,a4).
tparcb(t5,p6,a4,a8).
tparc(t5,p3,a2).
tparc(t6,p4,a5).
tparc(t7,p7,a4).
tparc(t8,p8,a4).
tparc(t9,p5,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p5,a8,0).
holdsbonds(p6,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
