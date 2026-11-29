import SceneKit
import UIKit

/// Soft HT SoftThreadPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZCBlooms(on: root)
        addJZCStems(on: root)
        addJZCLeaves(on: root)
        addJZCBees(on: root)
        addJZCDew(on: root)
        addJZCGrass(on: root)
        addJZCButterfly(on: root)
        addJZCStone(on: root)
        addJZCSoil(on: root)
        addJZCCloth(on: root)
        addJZCBase(on: root)
        addJZCShadow(on: root)
        polishSoftThreadPegBarnMossCrestMaterials(on: root)
    }

    private static func addJZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZCStems(on root: SCNNode) {
        if root.childNode(withName: "htJZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZCBees(on root: SCNNode) {
        if root.childNode(withName: "htJZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZCDew(on root: SCNNode) {
        if root.childNode(withName: "htJZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZCStone(on root: SCNNode) {
        if root.childNode(withName: "htJZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZCBase(on root: SCNNode) {
        if root.childNode(withName: "htJZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
