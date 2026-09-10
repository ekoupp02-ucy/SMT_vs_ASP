%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarcb(p0,t2,a2,a3).
ptarc(p0,t4,a1).
ptarc(p0,t8,a2).
ptarc(p0,t10,a1).
ptarc(p2,t11,a1).
ptarc(p3,t0,a1).
ptarc(p4,t6,a1).
ptarc(p5,t7,a1).
ptarc(p6,t5,a1).
ptarc(p7,t9,a1).
ptarc(p8,t3,a1).
ptarc(p9,t1,a0).
tparc(t0,p1,a1).
tparc(t1,p1,a0).
tparc(t2,p1,a3).
tparcb(t2,p1,a2,a3).
tparc(t3,p1,a1).
tparc(t4,p4,a1).
tparc(t5,p7,a1).
tparc(t6,p5,a1).
tparc(t7,p2,a1).
tparc(t8,p6,a2).
tparc(t9,p3,a1).
tparc(t10,p8,a1).
tparc(t11,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p9,a0,0).
holdsbonds(p0,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
