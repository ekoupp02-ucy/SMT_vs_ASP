%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t0,a3).
ptarc(p3,t0,a5).
ptarcb(p3,t3,a1,a2).
ptarcb(p4,t1,a3,a4).
ptarc(p5,t4,a5).
ptarc(p5,t8,a3).
ptarc(p5,t10,a3).
ptarc(p6,t5,a4).
ptarc(p7,t7,a4).
ptarc(p8,t9,a3).
ptarc(p9,t6,a4).
tparc(t0,p5,a3).
tparc(t0,p5,a5).
tparcb(t1,p6,a3,a4).
tparc(t2,p8,a3).
tparcb(t3,p1,a1,a2).
tparc(t4,p1,a5).
tparc(t5,p7,a4).
tparc(t6,p1,a4).
tparc(t7,p3,a4).
tparc(t8,p5,a3).
tparc(t9,p4,a3).
tparc(t10,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a5,0).
holdsbonds(p3,a1,a2,0).
holdsbonds(p4,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
