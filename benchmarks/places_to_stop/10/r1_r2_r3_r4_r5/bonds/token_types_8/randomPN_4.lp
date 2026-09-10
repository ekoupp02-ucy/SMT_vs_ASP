%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p4,t0,a6).
ptarc(p4,t0,a7).
ptarc(p4,t0,a0).
ptarc(p4,t0,a4).
ptarc(p4,t0,a5).
ptarc(p5,t5,a6).
ptarcb(p5,t5,a2,a6).
ptarc(p6,t3,a5).
ptarc(p6,t3,a4).
ptarc(p6,t3,a0).
ptarc(p7,t2,a6).
ptarc(p8,t1,a2).
tparcb(t0,p6,a4,a5).
tparc(t0,p1,a0).
tparc(t0,p1,a6).
tparc(t0,p2,a7).
tparc(t1,p4,a2).
tparc(t2,p5,a6).
tparc(t3,p9,a5).
tparcb(t3,p3,a0,a4).
tparc(t4,p7,a7).
tparc(t5,p8,a6).
tparcb(t5,p8,a2,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p4,a0,0).
holds(p4,a4,0).
holds(p4,a5,0).
holdsbonds(p5,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
