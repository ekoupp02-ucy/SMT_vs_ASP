%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t2,a1).
ptarc(p0,t3,a1).
ptarc(p0,t6,a0).
ptarc(p2,t9,a1).
ptarcb(p3,t0,a1,a2).
ptarc(p5,t5,a1).
ptarc(p6,t8,a1).
ptarc(p7,t7,a1).
ptarc(p8,t4,a3).
ptarc(p9,t10,a2).
tparcb(t0,p9,a1,a2).
tparc(t1,p6,a3).
tparc(t2,p6,a1).
tparc(t3,p6,a1).
tparc(t4,p3,a3).
tparc(t5,p4,a1).
tparc(t6,p6,a0).
tparc(t7,p2,a1).
tparc(t8,p7,a1).
tparc(t9,p8,a1).
tparc(t10,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holdsbonds(p3,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
