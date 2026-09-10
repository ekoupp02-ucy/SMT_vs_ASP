%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p0,t7,a3).
ptarc(p2,t2,a4).
ptarc(p2,t3,a2).
ptarc(p3,t6,a2).
ptarc(p4,t3,a1).
ptarc(p5,t4,a4).
ptarc(p5,t5,a1).
ptarc(p5,t9,a2).
ptarc(p6,t3,a3).
ptarc(p7,t8,a2).
ptarc(p8,t0,a2).
ptarc(p8,t0,a1).
ptarc(p8,t0,a4).
ptarcb(p8,t0,a0,a5).
ptarc(p9,t10,a4).
tparc(t0,p3,a2).
tparcb(t0,p3,a0,a5).
tparc(t0,p4,a1).
tparc(t0,p9,a4).
tparc(t1,p2,a4).
tparc(t2,p2,a4).
tparc(t3,p7,a1).
tparcb(t3,p7,a2,a3).
tparc(t4,p5,a4).
tparc(t5,p5,a1).
tparc(t6,p6,a2).
tparc(t7,p1,a3).
tparc(t8,p5,a2).
tparc(t9,p8,a2).
tparc(t10,p1,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a2,0).
holds(p4,a1,0).
holdsbonds(p8,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
