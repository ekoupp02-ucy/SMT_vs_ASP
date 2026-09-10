%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t2,a0).
ptarc(p3,t0,a0).
ptarc(p4,t3,a1).
ptarcb(p4,t3,a0,a1).
ptarc(p5,t6,a0).
ptarc(p7,t1,a1).
ptarc(p8,t7,a0).
ptarc(p9,t4,a0).
ptarc(p9,t4,a1).
tparc(t0,p5,a0).
tparc(t1,p4,a1).
tparc(t2,p3,a0).
tparc(t3,p2,a1).
tparcb(t3,p2,a0,a1).
tparc(t4,p1,a0).
tparc(t4,p1,a1).
tparc(t5,p7,a1).
tparc(t6,p8,a0).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
