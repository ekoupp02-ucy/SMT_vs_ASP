%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a2).
ptarc(p2,t1,a5).
ptarc(p2,t1,a3).
ptarc(p3,t4,a1).
ptarc(p4,t3,a1).
ptarc(p5,t2,a1).
ptarcb(p5,t2,a6,a7).
ptarc(p7,t5,a5).
ptarc(p8,t6,a5).
ptarc(p9,t0,a1).
tparc(t0,p4,a1).
tparc(t1,p1,a3).
tparc(t1,p7,a5).
tparc(t2,p2,a1).
tparcb(t2,p2,a6,a7).
tparc(t3,p3,a1).
tparc(t4,p5,a1).
tparc(t5,p8,a5).
tparc(t6,p6,a5).
tparc(t7,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a3,0).
holds(p2,a5,0).
holds(p3,a1,0).
holdsbonds(p5,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
