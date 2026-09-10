%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a6).
ptarc(p0,t7,a7).
ptarc(p2,t4,a1).
ptarc(p3,t8,a5).
ptarc(p4,t3,a1).
ptarc(p5,t0,a4).
ptarc(p5,t0,a2).
ptarcb(p5,t0,a1,a7).
ptarcb(p5,t6,a5,a6).
ptarc(p6,t1,a5).
ptarc(p7,t2,a1).
ptarc(p8,t9,a7).
tparc(t0,p9,a2).
tparc(t0,p9,a4).
tparcb(t0,p9,a1,a7).
tparc(t1,p3,a5).
tparc(t2,p4,a1).
tparc(t3,p2,a1).
tparc(t4,p5,a1).
tparc(t5,p3,a6).
tparcb(t6,p1,a5,a6).
tparc(t7,p8,a7).
tparc(t8,p7,a5).
tparc(t9,p6,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p5,a2,0).
holds(p5,a4,0).
holdsbonds(p5,a1,a7,0).
holdsbonds(p5,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
