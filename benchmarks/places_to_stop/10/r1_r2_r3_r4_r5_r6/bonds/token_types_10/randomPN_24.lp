%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p0,t6,a0).
ptarc(p3,t1,a7).
ptarc(p4,t2,a0).
ptarc(p5,t3,a7).
ptarc(p6,t4,a1).
ptarc(p6,t5,a5).
ptarc(p8,t7,a0).
ptarcb(p9,t0,a0,a1).
tparcb(t0,p6,a0,a1).
tparc(t1,p5,a7).
tparc(t2,p2,a0).
tparc(t3,p4,a7).
tparc(t4,p3,a1).
tparc(t5,p6,a5).
tparc(t6,p9,a0).
tparc(t6,p7,a1).
tparc(t7,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a7,0).
holds(p6,a5,0).
holdsbonds(p9,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
