import SceneKit
import UIKit

/// Soft HT SoftHayloftRopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftRopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTKBlooms(on: root)
        addGTKStems(on: root)
        addGTKLeaves(on: root)
        addGTKBees(on: root)
        addGTKDew(on: root)
        addGTKGrass(on: root)
        addGTKButterfly(on: root)
        addGTKStone(on: root)
        addGTKSoil(on: root)
        addGTKCloth(on: root)
        addGTKBase(on: root)
        addGTKShadow(on: root)
        polishSoftHayloftRopeMossCrestMaterials(on: root)
    }

    private static func addGTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftRopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTKStems(on root: SCNNode) {
        if root.childNode(withName: "htGTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftRopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftRopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTKBees(on root: SCNNode) {
        if root.childNode(withName: "htGTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftRopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTKDew(on root: SCNNode) {
        if root.childNode(withName: "htGTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftRopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftRopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftRopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTKStone(on root: SCNNode) {
        if root.childNode(withName: "htGTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftRopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftRopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftRopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTKBase(on root: SCNNode) {
        if root.childNode(withName: "htGTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftRopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftRopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftRopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
