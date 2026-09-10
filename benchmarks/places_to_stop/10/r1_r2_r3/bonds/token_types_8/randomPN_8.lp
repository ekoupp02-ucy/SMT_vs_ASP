%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a2).
ptarc(p2,t0,a7).
ptarc(p3,t3,a0).
ptarc(p4,t6,a0).
ptarcb(p4,t6,a0,a4).
ptarc(p5,t1,a1).
ptarc(p6,t4,a7).
ptarc(p7,t2,a2).
ptarc(p8,t7,a1).
ptarc(p9,t8,a7).
tparc(t0,p9,a7).
tparc(t1,p8,a1).
tparc(t2,p1,a2).
tparc(t3,p4,a0).
tparc(t4,p5,a7).
tparc(t5,p6,a2).
tparc(t6,p7,a0).
tparcb(t6,p7,a0,a4).
tparc(t7,p2,a1).
tparc(t8,p3,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a7,0).
holds(p5,a1,0).
holdsbonds(p4,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
