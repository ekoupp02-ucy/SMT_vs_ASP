%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t2,a0,a2).
ptarc(p0,t3,a4).
ptarc(p0,t4,a4).
ptarc(p2,t6,a4).
ptarc(p3,t1,a4).
ptarc(p4,t9,a5).
ptarc(p5,t5,a5).
ptarc(p6,t7,a4).
ptarc(p8,t8,a5).
ptarc(p9,t0,a0).
ptarc(p9,t0,a2).
ptarc(p9,t0,a5).
ptarc(p9,t0,a4).
ptarc(p9,t0,a3).
tparc(t0,p1,a0).
tparc(t0,p2,a2).
tparc(t0,p7,a4).
tparc(t0,p8,a5).
tparc(t0,p8,a3).
tparc(t1,p3,a4).
tparcb(t2,p7,a0,a2).
tparc(t3,p6,a4).
tparc(t4,p2,a4).
tparc(t5,p4,a5).
tparc(t6,p6,a4).
tparc(t7,p5,a4).
tparc(t8,p3,a5).
tparc(t9,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p4,a5,0).
holds(p9,a3,0).
holdsbonds(p0,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
