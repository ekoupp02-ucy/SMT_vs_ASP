%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t2,a3).
ptarc(p2,t1,a0).
ptarcb(p2,t1,a1,a3).
ptarc(p2,t7,a1).
ptarc(p3,t0,a2).
ptarc(p3,t0,a1).
ptarc(p3,t0,a0).
ptarc(p3,t0,a3).
ptarc(p5,t6,a2).
ptarc(p6,t4,a3).
ptarc(p6,t5,a3).
ptarc(p8,t3,a1).
ptarc(p9,t8,a3).
tparc(t0,p4,a3).
tparc(t0,p5,a0).
tparc(t0,p5,a1).
tparc(t0,p7,a2).
tparcb(t1,p5,a1,a3).
tparcb(t1,p5,a2,a3).
tparc(t1,p2,a0).
tparc(t2,p6,a3).
tparc(t3,p2,a1).
tparc(t4,p3,a3).
tparc(t5,p4,a3).
tparc(t6,p5,a2).
tparc(t7,p8,a1).
tparc(t8,p1,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holdsbonds(p2,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
