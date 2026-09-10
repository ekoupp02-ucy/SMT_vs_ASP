%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p2,t7,a7).
ptarc(p3,t5,a7).
ptarc(p4,t8,a2).
ptarc(p5,t6,a0).
ptarc(p6,t2,a7).
ptarc(p7,t3,a1).
ptarcb(p7,t3,a2,a4).
ptarc(p8,t0,a2).
ptarc(p9,t1,a7).
tparc(t0,p1,a2).
tparc(t1,p3,a7).
tparc(t2,p2,a7).
tparc(t3,p4,a1).
tparcb(t3,p4,a2,a4).
tparc(t4,p5,a0).
tparc(t5,p6,a7).
tparc(t6,p7,a0).
tparc(t7,p8,a7).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a7,0).
holds(p7,a1,0).
holdsbonds(p7,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
