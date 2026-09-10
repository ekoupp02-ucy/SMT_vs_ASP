%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p0,t5,a3).
ptarc(p2,t7,a3).
ptarc(p3,t0,a2).
ptarc(p4,t2,a3).
ptarc(p4,t2,a2).
ptarc(p4,t2,a0).
ptarc(p4,t2,a1).
ptarc(p5,t1,a2).
ptarcb(p5,t1,a0,a3).
ptarc(p6,t0,a3).
ptarc(p7,t6,a1).
ptarc(p8,t4,a3).
ptarc(p9,t8,a2).
tparc(t0,p2,a2).
tparc(t0,p1,a3).
tparcb(t1,p9,a0,a3).
tparcb(t1,p9,a2,a3).
tparc(t2,p6,a3).
tparc(t2,p6,a0).
tparc(t2,p7,a2).
tparc(t2,p7,a1).
tparc(t3,p4,a1).
tparc(t4,p2,a3).
tparc(t5,p5,a3).
tparc(t6,p3,a1).
tparc(t7,p8,a3).
tparc(t8,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a2,0).
holdsbonds(p5,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
