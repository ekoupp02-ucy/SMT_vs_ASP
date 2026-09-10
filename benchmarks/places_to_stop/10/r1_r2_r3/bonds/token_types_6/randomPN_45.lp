%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t7,a3).
ptarc(p3,t1,a3).
ptarc(p4,t3,a5).
ptarc(p5,t0,a0).
ptarc(p6,t5,a1).
ptarc(p7,t6,a2).
ptarc(p8,t4,a3).
ptarcb(p8,t4,a0,a5).
ptarc(p9,t8,a5).
tparc(t0,p1,a0).
tparc(t1,p2,a3).
tparc(t2,p6,a1).
tparc(t3,p9,a5).
tparc(t4,p5,a3).
tparcb(t4,p5,a0,a5).
tparc(t5,p4,a1).
tparc(t6,p3,a2).
tparc(t7,p8,a3).
tparc(t8,p7,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p2,a3,0).
holds(p7,a2,0).
holdsbonds(p8,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
