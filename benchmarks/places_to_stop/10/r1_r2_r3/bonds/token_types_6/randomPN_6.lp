%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t8,a3).
ptarc(p3,t7,a3).
ptarc(p4,t1,a3).
ptarc(p5,t6,a5).
ptarc(p6,t2,a5).
ptarc(p7,t4,a1).
ptarc(p8,t5,a2).
ptarcb(p8,t5,a1,a2).
ptarc(p9,t0,a3).
tparc(t0,p3,a3).
tparc(t1,p2,a3).
tparc(t2,p5,a5).
tparc(t3,p4,a4).
tparc(t4,p1,a1).
tparc(t5,p6,a2).
tparcb(t5,p6,a1,a2).
tparc(t6,p7,a5).
tparc(t7,p8,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p2,a3,0).
holds(p5,a5,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
