%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a3).
ptarc(p2,t2,a0).
ptarc(p2,t9,a0).
ptarc(p3,t1,a0).
ptarc(p3,t8,a2).
ptarc(p4,t0,a0).
ptarc(p5,t7,a0).
ptarc(p6,t10,a3).
ptarc(p7,t5,a1).
ptarc(p8,t3,a2).
ptarcb(p8,t3,a1,a2).
ptarc(p9,t4,a1).
tparc(t0,p2,a0).
tparc(t1,p5,a0).
tparc(t2,p1,a0).
tparc(t3,p3,a2).
tparcb(t3,p3,a1,a2).
tparc(t4,p4,a1).
tparc(t5,p1,a1).
tparc(t6,p6,a3).
tparc(t7,p7,a0).
tparc(t8,p5,a2).
tparc(t9,p8,a0).
tparc(t10,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a0,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
