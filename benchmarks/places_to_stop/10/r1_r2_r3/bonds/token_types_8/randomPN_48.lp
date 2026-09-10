%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t3,a1).
ptarc(p3,t0,a1).
ptarc(p4,t2,a0).
ptarc(p5,t4,a4).
ptarcb(p5,t4,a1,a3).
ptarc(p6,t5,a3).
ptarc(p7,t7,a1).
ptarc(p8,t6,a0).
ptarc(p9,t8,a0).
tparc(t0,p7,a1).
tparc(t1,p6,a3).
tparc(t2,p3,a0).
tparc(t3,p4,a1).
tparc(t4,p2,a4).
tparcb(t4,p2,a1,a3).
tparc(t5,p5,a3).
tparc(t6,p9,a0).
tparc(t7,p8,a1).
tparc(t8,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a0,0).
holds(p5,a4,0).
holdsbonds(p5,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
