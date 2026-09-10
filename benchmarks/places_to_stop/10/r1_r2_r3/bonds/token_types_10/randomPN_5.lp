%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a6).
ptarc(p2,t3,a4).
ptarc(p3,t1,a7).
ptarc(p4,t0,a6).
ptarcb(p4,t0,a4,a7).
ptarc(p5,t4,a4).
ptarc(p6,t5,a6).
ptarc(p7,t6,a4).
ptarc(p8,t7,a4).
ptarc(p9,t8,a7).
tparc(t0,p8,a6).
tparcb(t0,p8,a4,a7).
tparc(t1,p9,a7).
tparc(t2,p6,a6).
tparc(t3,p5,a4).
tparc(t4,p4,a4).
tparc(t5,p3,a6).
tparc(t6,p1,a4).
tparc(t7,p7,a4).
tparc(t8,p2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holdsbonds(p4,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
