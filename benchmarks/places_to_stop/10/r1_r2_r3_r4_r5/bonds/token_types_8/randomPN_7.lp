%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a0).
ptarc(p3,t4,a7).
ptarc(p4,t5,a1).
ptarc(p5,t6,a0).
ptarc(p6,t1,a1).
ptarc(p7,t7,a1).
ptarc(p8,t0,a3).
ptarcb(p8,t0,a1,a7).
ptarc(p9,t2,a5).
tparc(t0,p4,a3).
tparcb(t0,p4,a1,a7).
tparc(t1,p2,a1).
tparc(t2,p1,a5).
tparc(t3,p5,a0).
tparc(t4,p6,a7).
tparc(t5,p7,a1).
tparc(t6,p8,a0).
tparc(t7,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p8,a3,0).
holds(p9,a5,0).
holdsbonds(p8,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
