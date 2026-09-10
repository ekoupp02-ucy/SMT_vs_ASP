%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p2,t3,a7).
ptarc(p3,t2,a6).
ptarc(p4,t4,a4).
ptarc(p5,t0,a1).
ptarcb(p5,t0,a3,a4).
ptarc(p6,t7,a1).
ptarc(p7,t6,a7).
ptarc(p8,t5,a7).
ptarc(p9,t8,a7).
tparc(t0,p6,a1).
tparcb(t0,p6,a3,a4).
tparc(t1,p2,a7).
tparc(t2,p1,a6).
tparc(t3,p7,a7).
tparc(t4,p5,a4).
tparc(t5,p3,a7).
tparc(t6,p9,a7).
tparc(t7,p8,a1).
tparc(t8,p4,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p3,a6,0).
holds(p5,a1,0).
holdsbonds(p5,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
