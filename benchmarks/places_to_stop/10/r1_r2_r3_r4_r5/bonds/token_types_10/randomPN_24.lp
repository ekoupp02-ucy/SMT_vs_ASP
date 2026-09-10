%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a9).
ptarc(p0,t2,a4).
ptarc(p0,t3,a2).
ptarcb(p0,t5,a7,a8).
ptarc(p2,t8,a0).
ptarc(p3,t0,a8).
ptarc(p4,t6,a0).
ptarc(p5,t11,a0).
ptarc(p6,t0,a0).
ptarcb(p6,t7,a0,a8).
ptarc(p7,t9,a7).
ptarc(p8,t10,a0).
ptarc(p9,t4,a0).
tparcb(t0,p2,a0,a8).
tparc(t1,p1,a9).
tparc(t2,p1,a4).
tparc(t3,p1,a2).
tparc(t4,p1,a0).
tparcb(t5,p3,a7,a8).
tparc(t6,p2,a0).
tparcb(t7,p8,a0,a8).
tparc(t8,p5,a0).
tparc(t9,p6,a7).
tparc(t10,p4,a0).
tparc(t11,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a0,0).
holdsbonds(p0,a7,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
