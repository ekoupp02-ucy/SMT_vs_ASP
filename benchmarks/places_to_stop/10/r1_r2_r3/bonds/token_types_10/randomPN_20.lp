%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a9).
ptarc(p2,t6,a6).
ptarc(p3,t2,a6).
ptarc(p4,t3,a9).
ptarc(p5,t4,a9).
ptarcb(p5,t4,a3,a6).
ptarc(p6,t5,a9).
ptarc(p7,t0,a9).
ptarc(p8,t7,a9).
ptarc(p9,t8,a6).
tparc(t0,p6,a9).
tparc(t1,p8,a9).
tparc(t2,p2,a6).
tparc(t3,p3,a9).
tparc(t4,p1,a9).
tparcb(t4,p1,a3,a6).
tparc(t5,p5,a9).
tparc(t6,p9,a6).
tparc(t7,p4,a9).
tparc(t8,p7,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holdsbonds(p5,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
