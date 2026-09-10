%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a7).
ptarc(p2,t2,a2).
ptarc(p3,t6,a2).
ptarc(p4,t5,a4).
ptarc(p5,t4,a4).
ptarc(p6,t3,a4).
ptarc(p7,t1,a1).
ptarc(p8,t0,a4).
ptarc(p9,t8,a2).
ptarcb(p9,t8,a2,a6).
tparc(t0,p5,a4).
tparc(t1,p1,a1).
tparc(t2,p3,a2).
tparc(t3,p2,a4).
tparc(t4,p4,a4).
tparc(t5,p6,a4).
tparc(t6,p9,a2).
tparc(t7,p8,a7).
tparc(t8,p7,a2).
tparcb(t8,p7,a2,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p4,a4,0).
holds(p7,a1,0).
holdsbonds(p9,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
