%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p2,t7,a0).
ptarc(p3,t3,a4).
ptarc(p4,t4,a4).
ptarc(p5,t7,a4).
ptarc(p6,t0,a4).
ptarc(p6,t0,a5).
ptarc(p6,t0,a2).
ptarc(p7,t5,a5).
ptarc(p8,t2,a4).
ptarcb(p8,t2,a0,a1).
ptarc(p9,t1,a4).
tparc(t0,p7,a5).
tparcb(t0,p5,a2,a4).
tparc(t1,p1,a4).
tparc(t2,p3,a4).
tparcb(t2,p3,a0,a1).
tparc(t3,p4,a4).
tparc(t4,p6,a4).
tparc(t5,p2,a5).
tparc(t6,p8,a5).
tparcb(t7,p9,a0,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a5,0).
holds(p3,a4,0).
holds(p6,a2,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
