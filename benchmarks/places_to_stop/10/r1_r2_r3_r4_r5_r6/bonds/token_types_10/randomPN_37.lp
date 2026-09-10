%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t0,a6).
ptarcb(p3,t2,a1,a6).
ptarc(p5,t3,a6).
ptarc(p5,t4,a1).
ptarcb(p6,t1,a1,a6).
ptarc(p7,t6,a2).
ptarc(p8,t7,a4).
ptarc(p9,t8,a6).
tparc(t0,p9,a6).
tparcb(t1,p3,a1,a6).
tparcb(t2,p5,a1,a6).
tparc(t3,p2,a6).
tparc(t4,p5,a1).
tparc(t5,p8,a4).
tparc(t6,p1,a2).
tparc(t7,p6,a4).
tparc(t8,p7,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p7,a2,0).
holdsbonds(p3,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
