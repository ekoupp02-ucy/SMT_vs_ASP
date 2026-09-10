%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a1).
ptarc(p2,t0,a4).
ptarc(p3,t2,a1).
ptarc(p4,t1,a1).
ptarc(p5,t4,a1).
ptarc(p6,t5,a2).
ptarc(p7,t7,a0).
ptarcb(p7,t7,a2,a4).
ptarc(p8,t6,a0).
ptarc(p9,t3,a1).
tparc(t0,p7,a4).
tparc(t1,p3,a1).
tparc(t2,p2,a1).
tparc(t3,p5,a1).
tparc(t4,p4,a1).
tparc(t5,p1,a2).
tparc(t6,p6,a0).
tparc(t7,p8,a0).
tparcb(t7,p8,a2,a4).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p7,a0,0).
holdsbonds(p7,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
