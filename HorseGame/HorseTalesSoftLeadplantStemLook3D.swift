import SceneKit
import UIKit

/// Soft HT SoftLeadplantStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadplantStemLook3D {

    static func applyAll(on root: SCNNode) {
        addLptBlooms(on: root)
        addLptStems(on: root)
        addLptLeaves(on: root)
        addLptBees(on: root)
        addLptDew(on: root)
        addLptGrass(on: root)
        addLptButterfly(on: root)
        addLptStone(on: root)
        addLptSoil(on: root)
        addLptCloth(on: root)
        addLptBase(on: root)
        addLptShadow(on: root)
        polishSoftLeadplantStemMaterials(on: root)
    }

    private static func addLptBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLptBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadplantStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLptStems(on root: SCNNode) {
        if root.childNode(withName: "htLptStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadplantStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLptLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLptLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadplantStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLptBees(on root: SCNNode) {
        if root.childNode(withName: "htLptBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadplantStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLptDew(on root: SCNNode) {
        if root.childNode(withName: "htLptDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadplantStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLptGrass(on root: SCNNode) {
        if root.childNode(withName: "htLptGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadplantStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLptButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLptButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadplantStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLptStone(on root: SCNNode) {
        if root.childNode(withName: "htLptStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadplantStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLptSoil(on root: SCNNode) {
        if root.childNode(withName: "htLptSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLptCloth(on root: SCNNode) {
        if root.childNode(withName: "htLptCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLptBase(on root: SCNNode) {
        if root.childNode(withName: "htLptBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLptShadow(on root: SCNNode) {
        if root.childNode(withName: "htLptShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLptShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadplantStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
