%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a5).
ptarc(p2,t4,a1).
ptarcb(p2,t4,a5,a9).
ptarc(p3,t1,a2).
ptarc(p4,t2,a5).
ptarc(p5,t0,a1).
ptarc(p5,t0,a8).
ptarc(p5,t0,a6).
ptarc(p6,t5,a2).
ptarc(p7,t6,a2).
ptarc(p9,t7,a1).
tparc(t0,p8,a6).
tparcb(t0,p9,a1,a8).
tparc(t1,p6,a2).
tparc(t2,p3,a5).
tparc(t3,p4,a5).
tparc(t4,p5,a1).
tparcb(t4,p5,a5,a9).
tparc(t5,p7,a2).
tparc(t6,p2,a2).
tparc(t7,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p2,a1,0).
holds(p3,a2,0).
holds(p5,a6,0).
holds(p5,a8,0).
holdsbonds(p2,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
