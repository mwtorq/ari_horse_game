import SceneKit
import UIKit

/// Soft HT SoftZucchini accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZucchiniLook3D {

    static func applyAll(on root: SCNNode) {
        addSzcBlooms(on: root)
        addSzcStems(on: root)
        addSzcLeaves(on: root)
        addSzcBees(on: root)
        addSzcDew(on: root)
        addSzcGrass(on: root)
        addSzcButterfly(on: root)
        addSzcStone(on: root)
        addSzcSoil(on: root)
        addSzcCloth(on: root)
        addSzcBase(on: root)
        addSzcShadow(on: root)
        polishSoftZucchiniMaterials(on: root)
    }

    private static func addSzcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSzcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softZucchiniBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzcStems(on root: SCNNode) {
        if root.childNode(withName: "htSzcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softZucchiniStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSzcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softZucchiniLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSzcBees(on root: SCNNode) {
        if root.childNode(withName: "htSzcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softZucchiniBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzcDew(on root: SCNNode) {
        if root.childNode(withName: "htSzcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softZucchiniDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSzcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSzcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softZucchiniGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSzcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSzcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softZucchiniButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzcStone(on root: SCNNode) {
        if root.childNode(withName: "htSzcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softZucchiniStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSzcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZucchiniSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSzcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZucchiniCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzcBase(on root: SCNNode) {
        if root.childNode(withName: "htSzcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZucchiniBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSzcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZucchiniShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZucchiniMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
