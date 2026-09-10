%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a1).
ptarcb(p2,t6,a4,a9).
ptarc(p3,t4,a5).
ptarcb(p4,t3,a0,a5).
ptarc(p5,t0,a9).
ptarc(p6,t5,a0).
ptarc(p7,t1,a4).
ptarc(p7,t1,a9).
ptarc(p7,t1,a5).
ptarc(p8,t5,a5).
ptarcb(p9,t2,a5,a9).
tparc(t0,p4,a9).
tparc(t1,p2,a5).
tparcb(t1,p9,a4,a9).
tparcb(t2,p3,a5,a9).
tparcb(t3,p8,a0,a5).
tparc(t4,p5,a5).
tparcb(t5,p1,a0,a5).
tparcb(t6,p9,a4,a9).
tparc(t7,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a4,0).
holds(p4,a0,0).
holdsbonds(p9,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
