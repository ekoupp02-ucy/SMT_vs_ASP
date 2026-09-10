%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p0,t3,a1).
ptarc(p0,t4,a3).
ptarc(p3,t1,a3).
ptarc(p3,t1,a1).
ptarc(p3,t1,a0).
ptarc(p3,t1,a2).
ptarc(p4,t7,a3).
ptarc(p6,t5,a3).
ptarc(p7,t8,a3).
ptarc(p8,t0,a2).
ptarcb(p8,t0,a0,a3).
ptarc(p9,t6,a2).
tparc(t0,p2,a2).
tparcb(t0,p5,a0,a3).
tparc(t1,p1,a3).
tparc(t1,p1,a1).
tparc(t1,p2,a0).
tparc(t1,p5,a2).
tparc(t2,p3,a0).
tparc(t3,p3,a1).
tparc(t4,p6,a3).
tparc(t5,p4,a3).
tparc(t6,p1,a2).
tparc(t7,p8,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a2,0).
holdsbonds(p8,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
