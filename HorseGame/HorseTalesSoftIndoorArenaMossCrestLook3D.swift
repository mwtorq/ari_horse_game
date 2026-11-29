import SceneKit
import UIKit

/// Soft HT SoftIndoorArenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndoorArenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATABlooms(on: root)
        addATAStems(on: root)
        addATALeaves(on: root)
        addATABees(on: root)
        addATADew(on: root)
        addATAGrass(on: root)
        addATAButterfly(on: root)
        addATAStone(on: root)
        addATASoil(on: root)
        addATACloth(on: root)
        addATABase(on: root)
        addATAShadow(on: root)
        polishSoftIndoorArenaMossCrestMaterials(on: root)
    }

    private static func addATABlooms(on root: SCNNode) {
        if root.childNode(withName: "htATABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndoorArenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATAStems(on root: SCNNode) {
        if root.childNode(withName: "htATAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndoorArenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATALeaves(on root: SCNNode) {
        if root.childNode(withName: "htATALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndoorArenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATABees(on root: SCNNode) {
        if root.childNode(withName: "htATABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndoorArenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATADew(on root: SCNNode) {
        if root.childNode(withName: "htATADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndoorArenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATAGrass(on root: SCNNode) {
        if root.childNode(withName: "htATAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndoorArenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndoorArenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATAStone(on root: SCNNode) {
        if root.childNode(withName: "htATAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndoorArenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATASoil(on root: SCNNode) {
        if root.childNode(withName: "htATASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndoorArenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATACloth(on root: SCNNode) {
        if root.childNode(withName: "htATACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndoorArenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATABase(on root: SCNNode) {
        if root.childNode(withName: "htATABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndoorArenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATAShadow(on root: SCNNode) {
        if root.childNode(withName: "htATAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndoorArenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndoorArenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
