%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a6).
ptarc(p3,t1,a8).
ptarc(p4,t5,a0).
ptarc(p5,t3,a0).
ptarc(p5,t3,a1).
ptarc(p5,t3,a9).
ptarc(p6,t0,a4).
ptarc(p6,t0,a8).
ptarc(p6,t0,a1).
ptarcb(p6,t0,a0,a3).
ptarc(p7,t4,a0).
tparc(t0,p1,a4).
tparcb(t0,p1,a0,a3).
tparc(t0,p3,a8).
tparc(t0,p3,a1).
tparc(t1,p2,a8).
tparc(t2,p5,a6).
tparc(t3,p6,a1).
tparcb(t3,p7,a0,a9).
tparc(t4,p4,a0).
tparc(t5,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p3,a8,0).
holds(p5,a1,0).
holds(p5,a9,0).
holds(p6,a4,0).
holdsbonds(p6,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
