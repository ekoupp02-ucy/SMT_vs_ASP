%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t0,a2).
ptarc(p2,t0,a1).
ptarcb(p2,t0,a0,a3).
ptarc(p3,t3,a3).
ptarc(p4,t2,a2).
ptarc(p5,t4,a0).
ptarc(p6,t5,a3).
ptarc(p7,t6,a2).
ptarc(p8,t7,a3).
tparc(t0,p1,a1).
tparcb(t0,p1,a0,a3).
tparc(t0,p9,a2).
tparc(t1,p3,a3).
tparc(t2,p7,a2).
tparc(t3,p6,a3).
tparc(t4,p2,a0).
tparc(t5,p8,a3).
tparc(t6,p5,a2).
tparc(t7,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a1,0).
holds(p2,a2,0).
holdsbonds(p2,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
