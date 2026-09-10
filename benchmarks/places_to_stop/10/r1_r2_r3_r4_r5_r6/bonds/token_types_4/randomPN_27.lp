%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t1,a2).
ptarc(p0,t1,a0).
ptarc(p0,t1,a3).
ptarcb(p3,t7,a0,a3).
ptarc(p4,t0,a2).
ptarc(p4,t3,a0).
ptarc(p5,t4,a2).
ptarc(p6,t2,a2).
ptarc(p7,t6,a1).
ptarc(p8,t5,a3).
ptarc(p9,t8,a2).
tparc(t0,p9,a2).
tparcb(t1,p3,a0,a2).
tparc(t1,p7,a1).
tparc(t1,p7,a3).
tparc(t2,p5,a2).
tparc(t3,p1,a0).
tparc(t4,p4,a2).
tparc(t5,p6,a3).
tparc(t6,p2,a1).
tparcb(t7,p8,a0,a3).
tparc(t8,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holdsbonds(p3,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
