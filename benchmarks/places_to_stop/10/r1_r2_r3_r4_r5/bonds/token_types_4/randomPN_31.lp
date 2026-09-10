%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t3,a3).
ptarc(p0,t6,a1).
ptarc(p0,t7,a1).
ptarc(p2,t5,a3).
ptarc(p3,t4,a1).
ptarc(p4,t0,a0).
ptarc(p5,t2,a3).
ptarc(p6,t11,a0).
ptarc(p7,t10,a3).
ptarc(p8,t9,a0).
ptarcb(p8,t9,a2,a3).
ptarc(p9,t8,a1).
tparc(t0,p6,a0).
tparc(t1,p7,a3).
tparc(t2,p1,a3).
tparc(t3,p1,a3).
tparc(t4,p1,a1).
tparc(t5,p3,a3).
tparc(t6,p4,a1).
tparc(t7,p5,a1).
tparc(t8,p2,a1).
tparc(t9,p1,a0).
tparcb(t9,p1,a2,a3).
tparc(t10,p8,a3).
tparc(t11,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p4,a0,0).
holdsbonds(p8,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
