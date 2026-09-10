%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p0,t6,a2).
ptarc(p2,t0,a1).
ptarc(p2,t0,a0).
ptarc(p2,t0,a2).
ptarc(p3,t2,a0).
ptarcb(p3,t2,a0,a3).
ptarc(p4,t3,a3).
ptarc(p5,t4,a2).
ptarc(p7,t1,a3).
ptarc(p8,t7,a0).
ptarc(p9,t8,a1).
tparc(t0,p1,a2).
tparc(t0,p1,a0).
tparc(t0,p9,a1).
tparc(t1,p4,a3).
tparc(t2,p8,a0).
tparcb(t2,p8,a0,a3).
tparc(t3,p3,a3).
tparc(t4,p2,a2).
tparc(t5,p4,a3).
tparc(t6,p7,a2).
tparc(t7,p5,a0).
tparc(t8,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a1,0).
holdsbonds(p3,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
