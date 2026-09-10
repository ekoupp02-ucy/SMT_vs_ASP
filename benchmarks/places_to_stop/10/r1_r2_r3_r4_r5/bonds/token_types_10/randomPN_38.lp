%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p3,t1,a1).
ptarc(p4,t4,a7).
ptarc(p5,t3,a1).
ptarc(p6,t2,a0).
ptarc(p7,t5,a7).
ptarc(p8,t0,a8).
ptarcb(p8,t0,a7,a9).
ptarc(p9,t7,a9).
tparc(t0,p4,a8).
tparcb(t0,p4,a7,a9).
tparc(t1,p5,a1).
tparc(t2,p1,a0).
tparc(t3,p2,a1).
tparc(t4,p7,a7).
tparc(t5,p6,a7).
tparc(t6,p8,a0).
tparc(t7,p3,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p3,a1,0).
holds(p8,a8,0).
holdsbonds(p8,a7,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
