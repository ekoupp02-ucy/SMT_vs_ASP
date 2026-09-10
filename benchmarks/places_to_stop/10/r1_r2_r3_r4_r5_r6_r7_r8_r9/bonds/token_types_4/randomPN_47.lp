%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t2,a0).
ptarc(p0,t3,a2).
ptarc(p0,t3,a0).
ptarc(p0,t3,a1).
ptarc(p0,t4,a1).
ptarc(p2,t6,a0).
ptarc(p2,t6,a1).
ptarc(p2,t6,a3).
ptarc(p4,t5,a1).
ptarcb(p5,t1,a0,a2).
ptarc(p6,t0,a1).
ptarc(p7,t7,a0).
ptarc(p8,t1,a1).
ptarc(p8,t1,a3).
ptarc(p9,t8,a0).
tparc(t0,p1,a1).
tparc(t0,p3,a0).
tparc(t1,p1,a3).
tparcb(t1,p1,a0,a2).
tparc(t1,p3,a1).
tparc(t2,p7,a0).
tparc(t3,p1,a1).
tparc(t3,p1,a2).
tparc(t3,p3,a0).
tparc(t4,p4,a1).
tparc(t5,p2,a1).
tparcb(t6,p8,a1,a3).
tparc(t6,p5,a0).
tparc(t7,p4,a0).
tparc(t8,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a3,0).
holdsbonds(p5,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
