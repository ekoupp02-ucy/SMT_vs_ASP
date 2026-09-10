%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t3,a5).
ptarc(p2,t2,a2).
ptarc(p2,t2,a3).
ptarc(p2,t6,a1).
ptarcb(p3,t5,a2,a3).
ptarc(p3,t9,a5).
ptarc(p4,t4,a1).
ptarc(p5,t0,a0).
ptarc(p6,t8,a5).
ptarc(p6,t8,a3).
ptarc(p6,t8,a4).
ptarc(p7,t9,a4).
ptarc(p8,t7,a2).
ptarc(p9,t10,a5).
tparc(t0,p1,a0).
tparc(t1,p4,a1).
tparc(t2,p7,a3).
tparc(t2,p3,a2).
tparc(t3,p4,a5).
tparc(t4,p2,a1).
tparcb(t5,p3,a2,a3).
tparc(t6,p6,a1).
tparc(t7,p5,a2).
tparc(t8,p7,a4).
tparcb(t8,p3,a3,a5).
tparcb(t9,p9,a4,a5).
tparc(t10,p8,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p5,a0,0).
holds(p6,a4,0).
holdsbonds(p3,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
