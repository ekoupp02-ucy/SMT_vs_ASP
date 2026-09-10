%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t6,a0).
ptarc(p3,t7,a4).
ptarc(p4,t3,a6).
ptarc(p5,t4,a8).
ptarc(p6,t5,a6).
ptarc(p7,t0,a7).
ptarcb(p7,t0,a1,a8).
ptarc(p8,t2,a0).
ptarc(p9,t8,a8).
tparc(t0,p5,a7).
tparcb(t0,p5,a1,a8).
tparc(t1,p3,a4).
tparc(t2,p2,a0).
tparc(t3,p6,a6).
tparc(t4,p9,a8).
tparc(t5,p1,a6).
tparc(t6,p7,a0).
tparc(t7,p8,a4).
tparc(t8,p4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p4,a6,0).
holds(p7,a7,0).
holdsbonds(p7,a1,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
