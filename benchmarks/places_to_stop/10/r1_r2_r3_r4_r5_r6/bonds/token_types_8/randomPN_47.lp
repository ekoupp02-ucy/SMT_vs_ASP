%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p3,t0,a6).
ptarc(p4,t2,a2).
ptarcb(p4,t2,a1,a6).
ptarcb(p5,t1,a1,a6).
ptarc(p6,t4,a1).
ptarcb(p7,t5,a1,a6).
ptarc(p9,t0,a1).
tparc(t0,p1,a6).
tparc(t0,p6,a1).
tparcb(t1,p7,a1,a6).
tparc(t2,p3,a2).
tparcb(t2,p9,a1,a6).
tparc(t3,p5,a6).
tparc(t4,p2,a1).
tparcb(t5,p4,a1,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p4,a2,0).
holdsbonds(p4,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
