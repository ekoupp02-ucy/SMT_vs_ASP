%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarc(p2,t1,a1).
ptarc(p3,t2,a0).
ptarc(p4,t4,a3).
ptarc(p5,t0,a0).
ptarc(p6,t3,a2).
ptarc(p7,t7,a0).
ptarc(p8,t6,a0).
ptarc(p9,t8,a1).
ptarcb(p9,t8,a2,a3).
tparc(t0,p3,a0).
tparc(t1,p1,a1).
tparc(t2,p2,a0).
tparc(t3,p9,a2).
tparc(t4,p5,a3).
tparc(t5,p7,a0).
tparc(t6,p6,a0).
tparc(t7,p8,a0).
tparc(t8,p4,a1).
tparcb(t8,p4,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a1,0).
holdsbonds(p9,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
