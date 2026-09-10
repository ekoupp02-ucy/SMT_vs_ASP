%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t7,a5).
ptarc(p3,t3,a5).
ptarc(p4,t0,a6).
ptarc(p5,t1,a2).
ptarc(p5,t1,a5).
ptarc(p5,t1,a6).
ptarc(p6,t5,a5).
ptarc(p7,t7,a2).
ptarc(p8,t6,a6).
ptarc(p9,t2,a0).
ptarcb(p9,t2,a1,a5).
tparc(t0,p8,a6).
tparcb(t1,p2,a5,a6).
tparc(t1,p7,a2).
tparc(t2,p3,a0).
tparcb(t2,p3,a1,a5).
tparc(t3,p6,a5).
tparc(t4,p5,a3).
tparc(t5,p4,a5).
tparc(t6,p1,a6).
tparc(t7,p9,a2).
tparc(t7,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p4,a6,0).
holds(p5,a2,0).
holds(p9,a0,0).
holdsbonds(p9,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
