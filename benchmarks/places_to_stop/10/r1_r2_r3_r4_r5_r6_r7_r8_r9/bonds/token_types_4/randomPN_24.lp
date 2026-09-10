%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarcb(p0,t4,a2,a3).
ptarc(p2,t1,a3).
ptarc(p2,t1,a1).
ptarc(p2,t1,a0).
ptarc(p2,t1,a2).
ptarc(p2,t6,a0).
ptarc(p3,t2,a2).
ptarc(p6,t3,a3).
ptarc(p7,t5,a0).
ptarc(p8,t0,a2).
ptarc(p9,t7,a0).
tparc(t0,p3,a2).
tparc(t1,p4,a3).
tparcb(t1,p1,a1,a2).
tparc(t1,p9,a0).
tparc(t2,p2,a2).
tparc(t3,p5,a3).
tparc(t4,p7,a0).
tparcb(t4,p7,a2,a3).
tparc(t5,p8,a0).
tparc(t6,p2,a0).
tparc(t7,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a1,0).
holdsbonds(p0,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
