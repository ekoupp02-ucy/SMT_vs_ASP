%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p2,t2,a3).
ptarc(p2,t3,a3).
ptarc(p2,t4,a3).
ptarc(p2,t8,a3).
ptarc(p3,t10,a1).
ptarcb(p4,t5,a0,a3).
ptarc(p5,t1,a3).
ptarc(p6,t7,a3).
ptarc(p7,t0,a1).
ptarc(p7,t0,a0).
ptarc(p8,t9,a0).
tparc(t0,p8,a0).
tparc(t0,p3,a1).
tparc(t1,p2,a3).
tparc(t2,p2,a3).
tparc(t3,p2,a3).
tparc(t4,p2,a3).
tparcb(t5,p6,a0,a3).
tparc(t6,p5,a0).
tparc(t7,p1,a3).
tparc(t8,p7,a3).
tparc(t9,p4,a0).
tparc(t10,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a1,0).
holdsbonds(p4,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
