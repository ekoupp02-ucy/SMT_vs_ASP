%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a9).
ptarc(p0,t5,a8).
ptarc(p2,t6,a9).
ptarc(p3,t2,a9).
ptarc(p4,t3,a9).
ptarc(p5,t0,a9).
ptarc(p5,t0,a6).
ptarc(p5,t0,a8).
ptarc(p5,t0,a1).
ptarc(p5,t0,a0).
ptarcb(p5,t0,a2,a3).
ptarc(p9,t4,a0).
tparc(t0,p1,a6).
tparc(t0,p6,a8).
tparc(t0,p7,a9).
tparc(t0,p7,a0).
tparc(t0,p8,a1).
tparcb(t0,p8,a2,a3).
tparc(t1,p3,a9).
tparc(t2,p4,a9).
tparc(t3,p2,a9).
tparc(t4,p5,a0).
tparc(t5,p3,a8).
tparc(t6,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p5,a0,0).
holds(p5,a1,0).
holds(p5,a6,0).
holdsbonds(p5,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
