%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p2,t3,a2).
ptarcb(p3,t2,a1,a2).
ptarc(p4,t0,a9).
ptarc(p5,t5,a7).
ptarc(p5,t6,a5).
ptarc(p6,t1,a9).
ptarc(p7,t0,a1).
ptarc(p8,t3,a1).
tparc(t0,p9,a9).
tparc(t0,p1,a1).
tparc(t1,p3,a9).
tparcb(t2,p2,a1,a2).
tparc(t3,p4,a2).
tparc(t3,p7,a1).
tparc(t4,p5,a7).
tparc(t5,p6,a7).
tparc(t6,p5,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p4,a9,0).
holds(p5,a5,0).
holdsbonds(p3,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
