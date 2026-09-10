%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarcb(p0,t3,a2,a4).
ptarc(p2,t2,a0).
ptarc(p3,t0,a3).
ptarc(p4,t1,a0).
ptarc(p5,t5,a1).
ptarc(p6,t4,a5).
ptarc(p7,t7,a3).
ptarc(p8,t8,a3).
ptarc(p9,t6,a5).
tparc(t0,p7,a3).
tparc(t1,p2,a0).
tparc(t2,p3,a0).
tparc(t3,p4,a3).
tparcb(t3,p4,a2,a4).
tparc(t4,p1,a5).
tparc(t5,p6,a1).
tparc(t6,p5,a5).
tparc(t7,p8,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a0,0).
holds(p5,a1,0).
holds(p6,a5,0).
holdsbonds(p0,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
