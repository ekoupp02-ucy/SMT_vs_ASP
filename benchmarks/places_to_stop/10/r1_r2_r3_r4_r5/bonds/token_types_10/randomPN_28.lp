%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarcb(p2,t1,a0,a1).
ptarc(p3,t4,a4).
ptarc(p4,t3,a0).
ptarc(p6,t2,a0).
ptarc(p7,t5,a4).
ptarc(p8,t0,a4).
ptarc(p9,t7,a1).
tparc(t0,p3,a4).
tparcb(t1,p1,a0,a1).
tparc(t2,p4,a0).
tparc(t3,p2,a0).
tparc(t4,p7,a4).
tparc(t5,p6,a4).
tparc(t6,p8,a5).
tparc(t7,p5,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a4,0).
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
