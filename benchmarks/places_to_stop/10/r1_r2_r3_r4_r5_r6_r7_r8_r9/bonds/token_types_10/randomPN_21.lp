%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a6).
ptarc(p0,t2,a1).
ptarc(p0,t5,a7).
ptarcb(p0,t8,a4,a9).
ptarc(p2,t0,a2).
ptarc(p4,t0,a7).
ptarc(p5,t1,a7).
ptarcb(p5,t1,a2,a6).
ptarc(p5,t6,a9).
ptarcb(p5,t6,a2,a8).
ptarc(p6,t4,a3).
ptarc(p7,t0,a9).
ptarc(p8,t7,a8).
ptarc(p9,t3,a4).
tparc(t0,p1,a2).
tparc(t0,p3,a9).
tparc(t0,p4,a7).
tparc(t0,p4,a6).
tparc(t1,p8,a7).
tparcb(t1,p7,a2,a6).
tparc(t2,p1,a1).
tparc(t3,p5,a4).
tparc(t4,p1,a3).
tparc(t5,p1,a7).
tparc(t6,p7,a9).
tparcb(t6,p8,a2,a8).
tparc(t7,p6,a8).
tparcb(t8,p9,a4,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p6,a3,0).
holdsbonds(p0,a4,a9,0).
holdsbonds(p5,a2,a6,0).
holdsbonds(p5,a2,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
