import SceneKit
import UIKit

/// Soft HT SoftObstetricChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftObstetricChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCKBlooms(on: root)
        addGCKStems(on: root)
        addGCKLeaves(on: root)
        addGCKBees(on: root)
        addGCKDew(on: root)
        addGCKGrass(on: root)
        addGCKButterfly(on: root)
        addGCKStone(on: root)
        addGCKSoil(on: root)
        addGCKCloth(on: root)
        addGCKBase(on: root)
        addGCKShadow(on: root)
        polishSoftObstetricChainMossCrestMaterials(on: root)
    }

    private static func addGCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softObstetricChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCKStems(on root: SCNNode) {
        if root.childNode(withName: "htGCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softObstetricChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softObstetricChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCKBees(on root: SCNNode) {
        if root.childNode(withName: "htGCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softObstetricChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCKDew(on root: SCNNode) {
        if root.childNode(withName: "htGCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softObstetricChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softObstetricChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softObstetricChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCKStone(on root: SCNNode) {
        if root.childNode(withName: "htGCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softObstetricChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObstetricChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObstetricChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCKBase(on root: SCNNode) {
        if root.childNode(withName: "htGCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObstetricChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObstetricChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftObstetricChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
