import SceneKit
import UIKit

/// Soft HT SoftSpelt accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeltLook3D {

    static func applyAll(on root: SCNNode) {
        addSptBlooms(on: root)
        addSptStems(on: root)
        addSptLeaves(on: root)
        addSptBees(on: root)
        addSptDew(on: root)
        addSptGrass(on: root)
        addSptButterfly(on: root)
        addSptStone(on: root)
        addSptSoil(on: root)
        addSptCloth(on: root)
        addSptBase(on: root)
        addSptShadow(on: root)
        polishSoftSpeltMaterials(on: root)
    }

    private static func addSptBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSptBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeltBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSptStems(on root: SCNNode) {
        if root.childNode(withName: "htSptStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeltStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSptLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSptLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeltLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSptBees(on root: SCNNode) {
        if root.childNode(withName: "htSptBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeltBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSptDew(on root: SCNNode) {
        if root.childNode(withName: "htSptDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeltDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSptGrass(on root: SCNNode) {
        if root.childNode(withName: "htSptGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeltGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSptButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSptButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeltButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSptStone(on root: SCNNode) {
        if root.childNode(withName: "htSptStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeltStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSptSoil(on root: SCNNode) {
        if root.childNode(withName: "htSptSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpeltSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSptCloth(on root: SCNNode) {
        if root.childNode(withName: "htSptCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpeltCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSptBase(on root: SCNNode) {
        if root.childNode(withName: "htSptBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpeltBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSptShadow(on root: SCNNode) {
        if root.childNode(withName: "htSptShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSptShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpeltShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeltMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
