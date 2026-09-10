%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a6).
ptarc(p2,t6,a6).
ptarc(p3,t7,a4).
ptarc(p4,t3,a6).
ptarc(p5,t1,a4).
ptarc(p6,t5,a0).
ptarcb(p6,t5,a1,a4).
ptarc(p7,t0,a6).
ptarc(p8,t2,a6).
ptarc(p9,t8,a6).
tparc(t0,p9,a6).
tparc(t1,p3,a4).
tparc(t2,p4,a6).
tparc(t3,p2,a6).
tparc(t4,p5,a6).
tparc(t5,p1,a0).
tparcb(t5,p1,a1,a4).
tparc(t6,p7,a6).
tparc(t7,p8,a4).
tparc(t8,p6,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p6,a0,0).
holdsbonds(p6,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
