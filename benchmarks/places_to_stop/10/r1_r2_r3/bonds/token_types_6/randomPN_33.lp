%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a4).
ptarcb(p0,t4,a0,a2).
ptarc(p2,t2,a3).
ptarc(p3,t0,a4).
ptarc(p4,t3,a1).
ptarc(p5,t1,a0).
ptarc(p6,t5,a4).
ptarc(p7,t6,a3).
ptarc(p8,t7,a0).
ptarc(p9,t8,a1).
tparc(t0,p1,a4).
tparc(t1,p8,a0).
tparc(t2,p7,a3).
tparc(t3,p9,a1).
tparc(t4,p6,a4).
tparcb(t4,p6,a0,a2).
tparc(t5,p5,a4).
tparc(t6,p3,a3).
tparc(t7,p4,a0).
tparc(t8,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a3,0).
holds(p4,a1,0).
holdsbonds(p0,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
