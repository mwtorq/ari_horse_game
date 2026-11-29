import SceneKit
import UIKit

/// Soft HT SoftScrollPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJCBlooms(on: root)
        addJJCStems(on: root)
        addJJCLeaves(on: root)
        addJJCBees(on: root)
        addJJCDew(on: root)
        addJJCGrass(on: root)
        addJJCButterfly(on: root)
        addJJCStone(on: root)
        addJJCSoil(on: root)
        addJJCCloth(on: root)
        addJJCBase(on: root)
        addJJCShadow(on: root)
        polishSoftScrollPegBarnMossCrestMaterials(on: root)
    }

    private static func addJJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJCStems(on root: SCNNode) {
        if root.childNode(withName: "htJJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJCBees(on root: SCNNode) {
        if root.childNode(withName: "htJJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJCDew(on root: SCNNode) {
        if root.childNode(withName: "htJJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJCStone(on root: SCNNode) {
        if root.childNode(withName: "htJJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJCBase(on root: SCNNode) {
        if root.childNode(withName: "htJJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softScrollPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
