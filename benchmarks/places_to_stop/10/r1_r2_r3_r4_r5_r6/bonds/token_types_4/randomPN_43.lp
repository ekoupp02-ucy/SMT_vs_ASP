%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t0,a0).
ptarc(p2,t0,a3).
ptarcb(p2,t0,a1,a2).
ptarcb(p2,t4,a1,a3).
ptarc(p2,t7,a0).
ptarc(p3,t8,a1).
ptarc(p4,t6,a1).
ptarc(p5,t5,a0).
ptarc(p6,t3,a2).
ptarc(p7,t2,a1).
ptarc(p8,t9,a1).
ptarc(p9,t10,a2).
tparcb(t0,p4,a1,a2).
tparcb(t0,p4,a1,a3).
tparc(t0,p1,a0).
tparc(t1,p9,a2).
tparc(t2,p8,a1).
tparc(t3,p2,a2).
tparcb(t4,p4,a1,a3).
tparc(t5,p6,a0).
tparc(t6,p7,a1).
tparc(t7,p2,a0).
tparc(t8,p8,a1).
tparc(t9,p3,a1).
tparc(t10,p5,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p2,a3,0).
holdsbonds(p2,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
