%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p2,t1,a7).
ptarc(p3,t2,a0).
ptarc(p4,t0,a0).
ptarc(p5,t4,a6).
ptarc(p6,t3,a6).
ptarc(p7,t6,a0).
ptarc(p8,t7,a0).
ptarc(p9,t8,a7).
ptarcb(p9,t8,a2,a6).
tparc(t0,p3,a0).
tparc(t1,p1,a7).
tparc(t2,p7,a0).
tparc(t3,p5,a6).
tparc(t4,p9,a6).
tparc(t5,p6,a3).
tparc(t6,p8,a0).
tparc(t7,p2,a0).
tparc(t8,p4,a7).
tparcb(t8,p4,a2,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a7,0).
holds(p3,a0,0).
holdsbonds(p9,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
