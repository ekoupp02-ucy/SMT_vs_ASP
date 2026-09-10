%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p0,t10,a3).
ptarc(p2,t3,a0).
ptarcb(p2,t3,a0,a5).
ptarc(p3,t4,a2).
ptarc(p3,t8,a4).
ptarc(p4,t0,a2).
ptarc(p5,t2,a4).
ptarc(p6,t7,a0).
ptarc(p7,t6,a2).
ptarc(p8,t9,a2).
ptarc(p9,t1,a0).
tparc(t0,p8,a2).
tparc(t1,p2,a0).
tparc(t2,p2,a4).
tparc(t3,p6,a0).
tparcb(t3,p6,a0,a5).
tparc(t4,p4,a2).
tparc(t5,p5,a1).
tparc(t6,p3,a2).
tparc(t7,p7,a0).
tparc(t8,p4,a4).
tparc(t9,p1,a2).
tparc(t10,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p3,a2,0).
holds(p3,a4,0).
holdsbonds(p2,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
