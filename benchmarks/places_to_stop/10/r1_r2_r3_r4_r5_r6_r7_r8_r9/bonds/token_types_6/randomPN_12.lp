%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t5,a3).
ptarc(p0,t5,a4).
ptarc(p0,t5,a2).
ptarc(p0,t5,a5).
ptarc(p2,t6,a3).
ptarc(p2,t7,a4).
ptarc(p3,t3,a0).
ptarcb(p3,t3,a3,a5).
ptarc(p4,t4,a3).
ptarc(p5,t4,a4).
ptarc(p6,t2,a5).
ptarcb(p7,t0,a0,a2).
ptarc(p8,t8,a0).
ptarc(p9,t9,a4).
tparcb(t0,p1,a0,a2).
tparc(t1,p1,a0).
tparc(t2,p3,a5).
tparcb(t3,p4,a3,a5).
tparc(t3,p9,a0).
tparc(t4,p2,a3).
tparc(t4,p2,a4).
tparc(t5,p4,a2).
tparc(t5,p4,a5).
tparc(t5,p9,a3).
tparc(t5,p9,a4).
tparc(t6,p6,a3).
tparc(t7,p7,a4).
tparc(t8,p3,a0).
tparc(t9,p5,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holdsbonds(p3,a3,a5,0).
holdsbonds(p7,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
