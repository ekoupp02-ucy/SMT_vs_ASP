%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarc(p0,t10,a5).
ptarc(p2,t1,a6).
ptarc(p2,t6,a0).
ptarc(p3,t0,a6).
ptarc(p4,t4,a1).
ptarcb(p4,t4,a0,a5).
ptarc(p5,t7,a0).
ptarc(p6,t9,a0).
ptarc(p7,t8,a5).
ptarc(p8,t2,a0).
ptarc(p9,t3,a5).
tparc(t0,p4,a6).
tparc(t1,p1,a6).
tparc(t2,p4,a0).
tparc(t3,p7,a5).
tparc(t4,p2,a1).
tparcb(t4,p2,a0,a5).
tparc(t5,p5,a0).
tparc(t6,p1,a0).
tparc(t7,p6,a0).
tparc(t8,p3,a5).
tparc(t9,p8,a0).
tparc(t10,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p2,a6,0).
holds(p4,a1,0).
holdsbonds(p4,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
