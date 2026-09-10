%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t6,a0).
ptarc(p3,t2,a0).
ptarc(p4,t1,a0).
ptarc(p5,t0,a7).
ptarc(p6,t7,a5).
ptarcb(p6,t7,a4,a7).
ptarc(p7,t5,a5).
ptarc(p8,t4,a5).
ptarc(p9,t8,a7).
tparc(t0,p9,a7).
tparc(t1,p3,a0).
tparc(t2,p2,a0).
tparc(t3,p4,a4).
tparc(t4,p5,a5).
tparc(t5,p6,a5).
tparc(t6,p7,a0).
tparc(t7,p8,a5).
tparcb(t7,p8,a4,a7).
tparc(t8,p1,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p6,a5,0).
holdsbonds(p6,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
