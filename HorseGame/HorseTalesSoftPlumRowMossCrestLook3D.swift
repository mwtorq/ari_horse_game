import SceneKit
import UIKit

/// Soft HT SoftPlumRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlumRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJZBlooms(on: root)
        addAJZStems(on: root)
        addAJZLeaves(on: root)
        addAJZBees(on: root)
        addAJZDew(on: root)
        addAJZGrass(on: root)
        addAJZButterfly(on: root)
        addAJZStone(on: root)
        addAJZSoil(on: root)
        addAJZCloth(on: root)
        addAJZBase(on: root)
        addAJZShadow(on: root)
        polishSoftPlumRowMossCrestMaterials(on: root)
    }

    private static func addAJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlumRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJZStems(on root: SCNNode) {
        if root.childNode(withName: "htAJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlumRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlumRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJZBees(on root: SCNNode) {
        if root.childNode(withName: "htAJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlumRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJZDew(on root: SCNNode) {
        if root.childNode(withName: "htAJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlumRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlumRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlumRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJZStone(on root: SCNNode) {
        if root.childNode(withName: "htAJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlumRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJZBase(on root: SCNNode) {
        if root.childNode(withName: "htAJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlumRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
