%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a7).
ptarc(p2,t7,a8).
ptarc(p3,t1,a0).
ptarcb(p3,t1,a3,a4).
ptarc(p3,t4,a3).
ptarc(p4,t2,a4).
ptarc(p5,t3,a0).
ptarc(p5,t8,a3).
ptarc(p6,t9,a4).
ptarc(p7,t0,a0).
ptarc(p7,t0,a4).
ptarc(p7,t0,a7).
ptarc(p8,t5,a8).
tparcb(t0,p4,a4,a7).
tparc(t0,p5,a0).
tparc(t1,p9,a0).
tparcb(t1,p1,a3,a4).
tparc(t2,p6,a4).
tparc(t3,p3,a0).
tparc(t4,p3,a3).
tparc(t5,p2,a8).
tparc(t6,p7,a7).
tparc(t7,p2,a8).
tparc(t8,p5,a3).
tparc(t9,p8,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p3,a0,0).
holdsbonds(p3,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
