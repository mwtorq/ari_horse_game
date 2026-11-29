import SceneKit
import UIKit

/// Soft HT SoftAutomotivePlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutomotivePlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENKBlooms(on: root)
        addENKStems(on: root)
        addENKLeaves(on: root)
        addENKBees(on: root)
        addENKDew(on: root)
        addENKGrass(on: root)
        addENKButterfly(on: root)
        addENKStone(on: root)
        addENKSoil(on: root)
        addENKCloth(on: root)
        addENKBase(on: root)
        addENKShadow(on: root)
        polishSoftAutomotivePlugMossCrestMaterials(on: root)
    }

    private static func addENKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutomotivePlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENKStems(on root: SCNNode) {
        if root.childNode(withName: "htENKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutomotivePlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutomotivePlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENKBees(on root: SCNNode) {
        if root.childNode(withName: "htENKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutomotivePlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENKDew(on root: SCNNode) {
        if root.childNode(withName: "htENKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutomotivePlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENKGrass(on root: SCNNode) {
        if root.childNode(withName: "htENKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutomotivePlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutomotivePlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENKStone(on root: SCNNode) {
        if root.childNode(withName: "htENKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutomotivePlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENKSoil(on root: SCNNode) {
        if root.childNode(withName: "htENKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomotivePlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENKCloth(on root: SCNNode) {
        if root.childNode(withName: "htENKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomotivePlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENKBase(on root: SCNNode) {
        if root.childNode(withName: "htENKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomotivePlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENKShadow(on root: SCNNode) {
        if root.childNode(withName: "htENKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAutomotivePlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutomotivePlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
