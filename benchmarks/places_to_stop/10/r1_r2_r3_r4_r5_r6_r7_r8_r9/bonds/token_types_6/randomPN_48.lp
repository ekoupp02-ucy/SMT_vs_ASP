%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarc(p0,t8,a4).
ptarc(p2,t6,a4).
ptarc(p3,t2,a1).
ptarc(p4,t4,a5).
ptarc(p4,t9,a5).
ptarc(p5,t2,a2).
ptarc(p6,t1,a2).
ptarc(p7,t7,a2).
ptarc(p8,t0,a5).
ptarc(p9,t3,a2).
ptarcb(p9,t3,a1,a3).
tparc(t0,p4,a5).
tparc(t1,p1,a2).
tparc(t2,p7,a2).
tparc(t2,p7,a1).
tparcb(t3,p5,a1,a3).
tparcb(t3,p5,a2,a3).
tparc(t4,p4,a5).
tparc(t5,p4,a0).
tparc(t6,p6,a4).
tparc(t7,p2,a2).
tparc(t8,p8,a4).
tparc(t9,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p4,a5,0).
holds(p5,a2,0).
holdsbonds(p9,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
