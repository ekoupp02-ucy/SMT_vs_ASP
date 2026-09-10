%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t0,a0).
ptarc(p2,t0,a2).
ptarc(p2,t0,a3).
ptarc(p2,t0,a1).
ptarc(p2,t3,a0).
ptarc(p2,t3,a1).
ptarc(p2,t3,a2).
ptarc(p2,t3,a3).
ptarc(p3,t4,a0).
ptarc(p6,t1,a0).
ptarc(p7,t5,a1).
ptarc(p8,t7,a0).
ptarcb(p8,t7,a0,a1).
ptarc(p9,t6,a3).
tparc(t0,p4,a2).
tparcb(t0,p1,a0,a3).
tparc(t0,p5,a1).
tparc(t1,p8,a0).
tparc(t2,p7,a1).
tparcb(t3,p1,a1,a3).
tparc(t3,p4,a0).
tparc(t3,p4,a2).
tparc(t4,p6,a0).
tparc(t5,p3,a1).
tparc(t6,p2,a3).
tparc(t7,p9,a0).
tparcb(t7,p9,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a2,0).
holds(p2,a3,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
