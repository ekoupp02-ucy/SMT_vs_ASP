%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t0,a0).
ptarc(p3,t5,a0).
ptarcb(p3,t5,a3,a5).
ptarc(p4,t7,a4).
ptarc(p5,t2,a3).
ptarc(p6,t1,a4).
ptarc(p7,t6,a1).
ptarc(p8,t3,a1).
ptarc(p9,t8,a3).
tparc(t0,p1,a0).
tparc(t1,p4,a4).
tparc(t2,p3,a3).
tparc(t3,p7,a1).
tparc(t4,p5,a2).
tparc(t5,p9,a0).
tparcb(t5,p9,a3,a5).
tparc(t6,p2,a1).
tparc(t7,p8,a4).
tparc(t8,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holds(p4,a4,0).
holds(p7,a1,0).
holdsbonds(p3,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
