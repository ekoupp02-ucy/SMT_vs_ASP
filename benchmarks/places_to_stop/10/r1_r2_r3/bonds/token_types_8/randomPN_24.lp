%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a6).
ptarc(p2,t6,a4).
ptarc(p3,t1,a2).
ptarc(p4,t3,a6).
ptarc(p5,t7,a2).
ptarc(p6,t5,a4).
ptarc(p7,t0,a7).
ptarcb(p7,t0,a2,a7).
ptarc(p8,t8,a2).
ptarc(p9,t4,a4).
tparc(t0,p1,a7).
tparcb(t0,p1,a2,a7).
tparc(t1,p5,a2).
tparc(t2,p4,a6).
tparc(t3,p3,a6).
tparc(t4,p6,a4).
tparc(t5,p2,a4).
tparc(t6,p7,a4).
tparc(t7,p8,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a4,0).
holdsbonds(p7,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
