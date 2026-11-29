import SceneKit
import UIKit

/// Soft HT SoftClingWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClingWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIKBlooms(on: root)
        addCIKStems(on: root)
        addCIKLeaves(on: root)
        addCIKBees(on: root)
        addCIKDew(on: root)
        addCIKGrass(on: root)
        addCIKButterfly(on: root)
        addCIKStone(on: root)
        addCIKSoil(on: root)
        addCIKCloth(on: root)
        addCIKBase(on: root)
        addCIKShadow(on: root)
        polishSoftClingWrapMossCrestMaterials(on: root)
    }

    private static func addCIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softClingWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIKStems(on root: SCNNode) {
        if root.childNode(withName: "htCIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softClingWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softClingWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIKBees(on root: SCNNode) {
        if root.childNode(withName: "htCIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softClingWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIKDew(on root: SCNNode) {
        if root.childNode(withName: "htCIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softClingWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softClingWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softClingWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIKStone(on root: SCNNode) {
        if root.childNode(withName: "htCIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softClingWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClingWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClingWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIKBase(on root: SCNNode) {
        if root.childNode(withName: "htCIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClingWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softClingWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClingWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
