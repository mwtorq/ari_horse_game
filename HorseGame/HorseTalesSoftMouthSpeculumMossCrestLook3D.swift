import SceneKit
import UIKit

/// Soft HT SoftMouthSpeculumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMouthSpeculumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMKBlooms(on: root)
        addCMKStems(on: root)
        addCMKLeaves(on: root)
        addCMKBees(on: root)
        addCMKDew(on: root)
        addCMKGrass(on: root)
        addCMKButterfly(on: root)
        addCMKStone(on: root)
        addCMKSoil(on: root)
        addCMKCloth(on: root)
        addCMKBase(on: root)
        addCMKShadow(on: root)
        polishSoftMouthSpeculumMossCrestMaterials(on: root)
    }

    private static func addCMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMouthSpeculumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMKStems(on root: SCNNode) {
        if root.childNode(withName: "htCMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMouthSpeculumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMouthSpeculumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMKBees(on root: SCNNode) {
        if root.childNode(withName: "htCMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMouthSpeculumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMKDew(on root: SCNNode) {
        if root.childNode(withName: "htCMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMouthSpeculumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMouthSpeculumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMouthSpeculumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMKStone(on root: SCNNode) {
        if root.childNode(withName: "htCMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMouthSpeculumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMouthSpeculumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMouthSpeculumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMKBase(on root: SCNNode) {
        if root.childNode(withName: "htCMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMouthSpeculumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMouthSpeculumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMouthSpeculumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
