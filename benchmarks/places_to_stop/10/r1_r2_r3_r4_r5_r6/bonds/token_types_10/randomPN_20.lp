%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p0,t7,a7).
ptarcb(p0,t7,a2,a5).
ptarc(p3,t5,a5).
ptarc(p3,t8,a5).
ptarc(p5,t2,a1).
ptarc(p6,t3,a8).
ptarc(p7,t4,a5).
ptarc(p8,t6,a9).
ptarc(p9,t0,a1).
ptarc(p9,t0,a8).
ptarc(p9,t0,a9).
ptarc(p9,t0,a7).
tparc(t0,p6,a8).
tparc(t0,p5,a1).
tparcb(t0,p8,a7,a9).
tparc(t1,p7,a5).
tparc(t2,p1,a1).
tparc(t3,p2,a8).
tparc(t4,p3,a5).
tparc(t5,p3,a5).
tparc(t6,p4,a9).
tparc(t7,p7,a7).
tparcb(t7,p7,a2,a5).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p5,a1,0).
holds(p6,a8,0).
holds(p8,a9,0).
holdsbonds(p0,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
