%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a4).
ptarc(p0,t9,a2).
ptarc(p2,t0,a0).
ptarc(p2,t0,a5).
ptarc(p3,t2,a0).
ptarcb(p3,t2,a3,a4).
ptarc(p3,t10,a1).
ptarc(p4,t3,a0).
ptarc(p5,t5,a5).
ptarc(p5,t7,a5).
ptarc(p6,t4,a1).
ptarc(p7,t8,a3).
ptarc(p8,t1,a3).
ptarc(p9,t11,a0).
tparc(t0,p1,a0).
tparc(t0,p5,a5).
tparc(t1,p3,a3).
tparc(t2,p7,a0).
tparcb(t2,p7,a3,a4).
tparc(t3,p9,a0).
tparc(t4,p3,a1).
tparc(t5,p5,a5).
tparc(t6,p6,a4).
tparc(t7,p5,a5).
tparc(t8,p4,a3).
tparc(t9,p8,a2).
tparc(t10,p3,a1).
tparc(t11,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holds(p2,a5,0).
holds(p3,a1,0).
holdsbonds(p3,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
