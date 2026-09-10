%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p0,t2,a0).
ptarc(p0,t2,a4).
ptarc(p0,t2,a1).
ptarc(p0,t4,a5).
ptarc(p0,t4,a0).
ptarcb(p0,t4,a3,a6).
ptarc(p0,t7,a6).
ptarc(p2,t9,a7).
ptarcb(p3,t3,a1,a7).
ptarc(p4,t8,a5).
ptarc(p5,t5,a1).
ptarc(p6,t6,a2).
ptarc(p8,t0,a3).
ptarc(p9,t10,a1).
tparc(t0,p1,a3).
tparc(t1,p1,a5).
tparc(t2,p3,a1).
tparcb(t2,p4,a0,a4).
tparcb(t3,p5,a1,a7).
tparc(t4,p3,a0).
tparcb(t4,p3,a3,a6).
tparc(t4,p4,a5).
tparc(t5,p9,a1).
tparc(t6,p1,a2).
tparc(t7,p6,a6).
tparc(t8,p7,a5).
tparc(t9,p8,a7).
tparc(t10,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p6,a2,0).
holdsbonds(p0,a3,a6,0).
holdsbonds(p3,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
