import SceneKit
import UIKit

/// Soft HT SoftSaddleConchoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleConchoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPKBlooms(on: root)
        addHPKStems(on: root)
        addHPKLeaves(on: root)
        addHPKBees(on: root)
        addHPKDew(on: root)
        addHPKGrass(on: root)
        addHPKButterfly(on: root)
        addHPKStone(on: root)
        addHPKSoil(on: root)
        addHPKCloth(on: root)
        addHPKBase(on: root)
        addHPKShadow(on: root)
        polishSoftSaddleConchoMossCrestMaterials(on: root)
    }

    private static func addHPKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleConchoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPKStems(on root: SCNNode) {
        if root.childNode(withName: "htHPKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleConchoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleConchoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPKBees(on root: SCNNode) {
        if root.childNode(withName: "htHPKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleConchoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPKDew(on root: SCNNode) {
        if root.childNode(withName: "htHPKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleConchoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleConchoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleConchoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPKStone(on root: SCNNode) {
        if root.childNode(withName: "htHPKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleConchoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleConchoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleConchoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPKBase(on root: SCNNode) {
        if root.childNode(withName: "htHPKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleConchoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleConchoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleConchoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
