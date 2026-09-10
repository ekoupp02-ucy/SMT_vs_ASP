%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p2,t4,a6).
ptarc(p3,t6,a9).
ptarc(p4,t5,a5).
ptarc(p5,t0,a6).
ptarcb(p5,t0,a7,a9).
ptarc(p6,t2,a8).
ptarc(p7,t3,a1).
ptarc(p8,t7,a1).
ptarc(p9,t8,a7).
tparc(t0,p9,a6).
tparcb(t0,p9,a7,a9).
tparc(t1,p2,a6).
tparc(t2,p1,a8).
tparc(t3,p8,a1).
tparc(t4,p5,a6).
tparc(t5,p6,a5).
tparc(t6,p7,a9).
tparc(t7,p4,a1).
tparc(t8,p3,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p4,a5,0).
holds(p6,a8,0).
holds(p7,a1,0).
holdsbonds(p5,a7,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
