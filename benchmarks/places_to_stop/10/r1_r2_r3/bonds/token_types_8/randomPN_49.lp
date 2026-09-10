%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a5).
ptarc(p2,t1,a1).
ptarc(p3,t4,a0).
ptarc(p4,t7,a5).
ptarc(p5,t0,a0).
ptarc(p6,t2,a5).
ptarc(p7,t6,a0).
ptarc(p8,t3,a0).
ptarc(p9,t8,a7).
ptarcb(p9,t8,a0,a2).
tparc(t0,p9,a0).
tparc(t1,p1,a1).
tparc(t2,p4,a5).
tparc(t3,p3,a0).
tparc(t4,p7,a0).
tparc(t5,p6,a5).
tparc(t6,p5,a0).
tparc(t7,p8,a5).
tparc(t8,p2,a7).
tparcb(t8,p2,a0,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a1,0).
holds(p9,a7,0).
holdsbonds(p9,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
