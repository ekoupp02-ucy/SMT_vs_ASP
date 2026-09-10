%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t2,a2).
ptarc(p0,t6,a7).
ptarc(p0,t9,a0).
ptarc(p2,t8,a0).
ptarc(p3,t3,a7).
ptarc(p3,t3,a2).
ptarc(p3,t3,a4).
ptarc(p4,t0,a5).
ptarcb(p5,t4,a2,a7).
ptarc(p5,t8,a4).
ptarc(p6,t5,a2).
ptarc(p7,t6,a5).
ptarc(p8,t7,a3).
ptarc(p9,t10,a2).
tparc(t0,p1,a5).
tparc(t1,p8,a3).
tparc(t2,p6,a2).
tparcb(t3,p5,a4,a7).
tparc(t3,p2,a2).
tparcb(t4,p9,a2,a7).
tparc(t5,p3,a2).
tparc(t6,p1,a7).
tparc(t6,p7,a5).
tparc(t7,p1,a3).
tparcb(t8,p9,a0,a4).
tparc(t9,p6,a0).
tparc(t10,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p3,a4,0).
holds(p4,a5,0).
holdsbonds(p5,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
