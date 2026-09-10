%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p2,t3,a6).
ptarc(p3,t2,a7).
ptarc(p4,t4,a7).
ptarc(p5,t8,a1).
ptarcb(p5,t8,a7,a8).
ptarc(p6,t5,a7).
ptarc(p7,t6,a7).
ptarc(p8,t7,a6).
ptarc(p9,t0,a8).
tparc(t0,p1,a8).
tparc(t1,p3,a7).
tparc(t2,p6,a7).
tparc(t3,p8,a6).
tparc(t4,p5,a7).
tparc(t5,p7,a7).
tparc(t6,p2,a7).
tparc(t7,p4,a6).
tparc(t8,p9,a1).
tparcb(t8,p9,a7,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p5,a1,0).
holdsbonds(p5,a7,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
