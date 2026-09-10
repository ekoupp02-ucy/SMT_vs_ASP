%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p2,t3,a6).
ptarc(p3,t0,a2).
ptarcb(p3,t0,a2,a5).
ptarc(p4,t1,a2).
ptarc(p5,t4,a6).
ptarc(p6,t5,a2).
ptarc(p7,t6,a6).
ptarc(p8,t2,a6).
ptarc(p9,t8,a6).
tparc(t0,p6,a2).
tparcb(t0,p6,a2,a5).
tparc(t1,p1,a2).
tparc(t2,p5,a6).
tparc(t3,p9,a6).
tparc(t4,p7,a6).
tparc(t5,p2,a2).
tparc(t6,p3,a6).
tparc(t7,p8,a0).
tparc(t8,p4,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p2,a6,0).
holdsbonds(p3,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
