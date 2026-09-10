%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p2,t1,a0).
ptarc(p2,t1,a1).
ptarc(p2,t1,a4).
ptarc(p2,t1,a3).
ptarcb(p2,t1,a2,a5).
ptarc(p3,t2,a2).
ptarc(p3,t7,a4).
ptarc(p4,t3,a4).
ptarc(p7,t0,a4).
ptarc(p7,t6,a5).
ptarc(p8,t4,a5).
tparc(t0,p4,a4).
tparc(t1,p1,a4).
tparc(t1,p1,a3).
tparcb(t1,p1,a2,a5).
tparc(t1,p5,a0).
tparc(t1,p6,a1).
tparc(t2,p2,a2).
tparc(t3,p3,a4).
tparc(t4,p7,a5).
tparc(t5,p8,a5).
tparc(t6,p4,a5).
tparc(t7,p2,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p2,a1,0).
holds(p2,a3,0).
holds(p2,a4,0).
holdsbonds(p2,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
