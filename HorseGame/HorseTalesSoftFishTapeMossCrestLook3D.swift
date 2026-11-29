import SceneKit
import UIKit

/// Soft HT SoftFishTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFishTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEKBlooms(on: root)
        addEEKStems(on: root)
        addEEKLeaves(on: root)
        addEEKBees(on: root)
        addEEKDew(on: root)
        addEEKGrass(on: root)
        addEEKButterfly(on: root)
        addEEKStone(on: root)
        addEEKSoil(on: root)
        addEEKCloth(on: root)
        addEEKBase(on: root)
        addEEKShadow(on: root)
        polishSoftFishTapeMossCrestMaterials(on: root)
    }

    private static func addEEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFishTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEKStems(on root: SCNNode) {
        if root.childNode(withName: "htEEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFishTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFishTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEKBees(on root: SCNNode) {
        if root.childNode(withName: "htEEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFishTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEKDew(on root: SCNNode) {
        if root.childNode(withName: "htEEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFishTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFishTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFishTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEKStone(on root: SCNNode) {
        if root.childNode(withName: "htEEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFishTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFishTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFishTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEKBase(on root: SCNNode) {
        if root.childNode(withName: "htEEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFishTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFishTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFishTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
