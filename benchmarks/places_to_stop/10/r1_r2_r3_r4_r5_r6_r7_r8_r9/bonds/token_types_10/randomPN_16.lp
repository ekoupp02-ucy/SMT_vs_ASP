%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p0,t5,a0).
ptarcb(p0,t5,a7,a9).
ptarc(p0,t9,a1).
ptarc(p2,t6,a0).
ptarc(p3,t3,a0).
ptarc(p4,t4,a0).
ptarc(p6,t7,a3).
ptarc(p7,t1,a4).
ptarc(p7,t1,a9).
ptarc(p7,t1,a3).
ptarc(p7,t8,a0).
ptarcb(p8,t0,a2,a3).
ptarc(p9,t2,a0).
tparcb(t0,p1,a2,a3).
tparc(t1,p1,a4).
tparc(t1,p1,a3).
tparc(t1,p5,a9).
tparc(t2,p3,a0).
tparc(t3,p4,a0).
tparc(t4,p2,a0).
tparcb(t5,p4,a7,a9).
tparcb(t5,p6,a0,a3).
tparc(t6,p7,a0).
tparc(t7,p8,a3).
tparc(t8,p7,a0).
tparc(t9,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p7,a4,0).
holdsbonds(p0,a7,a9,0).
holdsbonds(p8,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
