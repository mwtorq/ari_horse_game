import SceneKit
import UIKit

/// Soft HT SoftWeldingMaskMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingMaskMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXKBlooms(on: root)
        addCXKStems(on: root)
        addCXKLeaves(on: root)
        addCXKBees(on: root)
        addCXKDew(on: root)
        addCXKGrass(on: root)
        addCXKButterfly(on: root)
        addCXKStone(on: root)
        addCXKSoil(on: root)
        addCXKCloth(on: root)
        addCXKBase(on: root)
        addCXKShadow(on: root)
        polishSoftWeldingMaskMossCrestMaterials(on: root)
    }

    private static func addCXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingMaskMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXKStems(on root: SCNNode) {
        if root.childNode(withName: "htCXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingMaskMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingMaskMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXKBees(on root: SCNNode) {
        if root.childNode(withName: "htCXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingMaskMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXKDew(on root: SCNNode) {
        if root.childNode(withName: "htCXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingMaskMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingMaskMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingMaskMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXKStone(on root: SCNNode) {
        if root.childNode(withName: "htCXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingMaskMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingMaskMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingMaskMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXKBase(on root: SCNNode) {
        if root.childNode(withName: "htCXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingMaskMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingMaskMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingMaskMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
