import SceneKit
import UIKit

/// Soft HT SoftSaddleSkirtBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSkirtBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPCBlooms(on: root)
        addHPCStems(on: root)
        addHPCLeaves(on: root)
        addHPCBees(on: root)
        addHPCDew(on: root)
        addHPCGrass(on: root)
        addHPCButterfly(on: root)
        addHPCStone(on: root)
        addHPCSoil(on: root)
        addHPCCloth(on: root)
        addHPCBase(on: root)
        addHPCShadow(on: root)
        polishSoftSaddleSkirtBarnMossCrestMaterials(on: root)
    }

    private static func addHPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSkirtBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPCStems(on root: SCNNode) {
        if root.childNode(withName: "htHPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSkirtBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSkirtBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPCBees(on root: SCNNode) {
        if root.childNode(withName: "htHPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSkirtBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPCDew(on root: SCNNode) {
        if root.childNode(withName: "htHPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSkirtBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSkirtBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSkirtBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPCStone(on root: SCNNode) {
        if root.childNode(withName: "htHPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSkirtBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSkirtBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSkirtBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPCBase(on root: SCNNode) {
        if root.childNode(withName: "htHPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSkirtBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSkirtBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSkirtBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
