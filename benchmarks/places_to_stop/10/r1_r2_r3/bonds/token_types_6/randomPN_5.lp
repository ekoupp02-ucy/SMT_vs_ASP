%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a1).
ptarc(p2,t2,a2).
ptarcb(p2,t2,a0,a4).
ptarc(p3,t1,a3).
ptarc(p4,t6,a4).
ptarc(p5,t4,a3).
ptarc(p6,t5,a4).
ptarc(p7,t0,a5).
ptarc(p8,t3,a4).
ptarc(p9,t8,a5).
tparc(t0,p9,a5).
tparc(t1,p5,a3).
tparc(t2,p3,a2).
tparcb(t2,p3,a0,a4).
tparc(t3,p6,a4).
tparc(t4,p1,a3).
tparc(t5,p4,a4).
tparc(t6,p7,a4).
tparc(t7,p8,a1).
tparc(t8,p2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a2,0).
holds(p3,a3,0).
holds(p7,a5,0).
holdsbonds(p2,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
