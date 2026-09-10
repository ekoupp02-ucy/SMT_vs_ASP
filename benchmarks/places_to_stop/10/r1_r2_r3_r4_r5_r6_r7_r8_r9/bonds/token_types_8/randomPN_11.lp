%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a2,a7).
ptarc(p2,t3,a2).
ptarc(p2,t6,a7).
ptarc(p3,t2,a2).
ptarc(p4,t0,a7).
ptarc(p4,t0,a4).
ptarc(p6,t4,a2).
ptarc(p8,t5,a7).
ptarc(p9,t7,a4).
tparc(t0,p8,a7).
tparc(t0,p9,a4).
tparcb(t1,p7,a2,a7).
tparc(t2,p2,a2).
tparc(t3,p6,a2).
tparc(t4,p4,a2).
tparc(t5,p5,a7).
tparc(t6,p6,a7).
tparc(t7,p1,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p4,a4,0).
holdsbonds(p0,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
