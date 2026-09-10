%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t7,a5).
ptarc(p2,t0,a2).
ptarc(p2,t0,a3).
ptarc(p2,t0,a0).
ptarc(p2,t0,a1).
ptarc(p4,t2,a3).
ptarc(p5,t3,a0).
ptarc(p6,t4,a1).
ptarc(p7,t5,a3).
ptarc(p8,t6,a3).
ptarc(p8,t6,a4).
ptarcb(p8,t6,a0,a2).
tparcb(t0,p8,a0,a3).
tparc(t0,p6,a2).
tparc(t0,p6,a1).
tparc(t1,p4,a3).
tparc(t2,p7,a3).
tparc(t3,p2,a0).
tparc(t4,p1,a1).
tparc(t5,p5,a3).
tparc(t6,p3,a3).
tparc(t6,p3,a4).
tparcb(t6,p3,a0,a2).
tparc(t7,p4,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a5,0).
holds(p2,a1,0).
holds(p8,a4,0).
holdsbonds(p8,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
