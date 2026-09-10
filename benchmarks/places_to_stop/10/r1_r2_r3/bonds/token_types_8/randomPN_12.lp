%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t3,a5).
ptarc(p3,t2,a4).
ptarcb(p3,t2,a3,a5).
ptarc(p4,t5,a7).
ptarc(p5,t6,a7).
ptarc(p6,t4,a7).
ptarc(p7,t0,a5).
ptarc(p8,t7,a6).
ptarc(p9,t8,a5).
tparc(t0,p1,a5).
tparc(t1,p3,a5).
tparc(t2,p2,a4).
tparcb(t2,p2,a3,a5).
tparc(t3,p9,a5).
tparc(t4,p5,a7).
tparc(t5,p6,a7).
tparc(t6,p7,a7).
tparc(t7,p4,a6).
tparc(t8,p8,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p3,a4,0).
holds(p4,a7,0).
holds(p8,a6,0).
holdsbonds(p3,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
