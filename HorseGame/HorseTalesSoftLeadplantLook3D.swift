import SceneKit
import UIKit

/// Soft HT SoftLeadplant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadplantLook3D {

    static func applyAll(on root: SCNNode) {
        addLplBlooms(on: root)
        addLplStems(on: root)
        addLplLeaves(on: root)
        addLplBees(on: root)
        addLplDew(on: root)
        addLplGrass(on: root)
        addLplButterfly(on: root)
        addLplStone(on: root)
        addLplSoil(on: root)
        addLplCloth(on: root)
        addLplBase(on: root)
        addLplShadow(on: root)
        polishSoftLeadplantMaterials(on: root)
    }

    private static func addLplBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLplBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadplantBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLplStems(on root: SCNNode) {
        if root.childNode(withName: "htLplStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadplantStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLplLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLplLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadplantLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLplBees(on root: SCNNode) {
        if root.childNode(withName: "htLplBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadplantBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLplDew(on root: SCNNode) {
        if root.childNode(withName: "htLplDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadplantDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLplGrass(on root: SCNNode) {
        if root.childNode(withName: "htLplGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadplantGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLplButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLplButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadplantButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLplStone(on root: SCNNode) {
        if root.childNode(withName: "htLplStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadplantStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLplSoil(on root: SCNNode) {
        if root.childNode(withName: "htLplSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLplCloth(on root: SCNNode) {
        if root.childNode(withName: "htLplCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLplBase(on root: SCNNode) {
        if root.childNode(withName: "htLplBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLplShadow(on root: SCNNode) {
        if root.childNode(withName: "htLplShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLplShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadplantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
