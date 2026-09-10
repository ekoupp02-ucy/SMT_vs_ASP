%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p2,t4,a5).
ptarc(p3,t2,a4).
ptarcb(p3,t2,a2,a3).
ptarc(p4,t3,a2).
ptarc(p5,t6,a5).
ptarc(p6,t5,a5).
ptarc(p7,t0,a1).
ptarc(p8,t1,a2).
ptarc(p9,t8,a2).
tparc(t0,p1,a1).
tparc(t1,p3,a2).
tparc(t2,p4,a4).
tparcb(t2,p4,a2,a3).
tparc(t3,p9,a2).
tparc(t4,p6,a5).
tparc(t5,p5,a5).
tparc(t6,p7,a5).
tparc(t7,p8,a0).
tparc(t8,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a5,0).
holds(p3,a4,0).
holds(p7,a1,0).
holdsbonds(p3,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
