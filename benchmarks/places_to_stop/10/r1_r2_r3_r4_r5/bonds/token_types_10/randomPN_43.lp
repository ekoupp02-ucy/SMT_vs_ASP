%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p0,t3,a4).
ptarcb(p2,t1,a5,a9).
ptarc(p3,t4,a1).
ptarc(p4,t0,a9).
ptarc(p5,t5,a7).
ptarc(p6,t6,a9).
ptarc(p8,t7,a4).
ptarc(p9,t8,a7).
tparc(t0,p6,a9).
tparcb(t1,p7,a5,a9).
tparc(t2,p8,a4).
tparc(t3,p8,a4).
tparc(t4,p4,a1).
tparc(t5,p9,a7).
tparc(t6,p5,a9).
tparc(t7,p3,a4).
tparc(t8,p2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a1,0).
holds(p5,a7,0).
holdsbonds(p2,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
