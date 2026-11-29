import SceneKit
import UIKit

/// Soft HT SoftPaprikaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaprikaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPaqBlooms(on: root)
        addPaqStems(on: root)
        addPaqLeaves(on: root)
        addPaqBees(on: root)
        addPaqDew(on: root)
        addPaqGrass(on: root)
        addPaqButterfly(on: root)
        addPaqStone(on: root)
        addPaqSoil(on: root)
        addPaqCloth(on: root)
        addPaqBase(on: root)
        addPaqShadow(on: root)
        polishSoftPaprikaCrestMaterials(on: root)
    }

    private static func addPaqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPaqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaprikaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaqStems(on root: SCNNode) {
        if root.childNode(withName: "htPaqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaprikaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPaqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaprikaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPaqBees(on root: SCNNode) {
        if root.childNode(withName: "htPaqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaprikaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaqDew(on root: SCNNode) {
        if root.childNode(withName: "htPaqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaprikaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPaqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPaqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaprikaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPaqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPaqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaprikaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaqStone(on root: SCNNode) {
        if root.childNode(withName: "htPaqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaprikaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPaqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaprikaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPaqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaprikaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaqBase(on root: SCNNode) {
        if root.childNode(withName: "htPaqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaprikaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaprikaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaprikaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
