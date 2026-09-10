%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p2,t1,a5).
ptarc(p3,t2,a5).
ptarc(p4,t8,a3).
ptarc(p5,t4,a3).
ptarcb(p5,t4,a1,a3).
ptarc(p6,t5,a1).
ptarc(p7,t6,a2).
ptarc(p8,t7,a3).
ptarc(p9,t0,a2).
tparc(t0,p7,a2).
tparc(t1,p1,a5).
tparc(t2,p2,a5).
tparc(t3,p6,a1).
tparc(t4,p8,a3).
tparcb(t4,p8,a1,a3).
tparc(t5,p5,a1).
tparc(t6,p3,a2).
tparc(t7,p4,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p2,a5,0).
holds(p7,a2,0).
holdsbonds(p5,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
