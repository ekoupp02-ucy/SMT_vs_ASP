%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p3,t0,a4).
ptarcb(p3,t0,a6,a9).
ptarc(p4,t1,a7).
ptarc(p5,t3,a7).
ptarc(p6,t6,a5).
ptarc(p7,t5,a9).
ptarc(p8,t4,a6).
ptarc(p9,t7,a4).
tparc(t0,p9,a4).
tparcb(t0,p9,a6,a9).
tparc(t1,p5,a7).
tparc(t2,p4,a7).
tparc(t3,p3,a7).
tparc(t4,p1,a6).
tparc(t5,p2,a9).
tparc(t6,p8,a5).
tparc(t7,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a4,0).
holds(p6,a5,0).
holdsbonds(p3,a6,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
