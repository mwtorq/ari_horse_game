import SceneKit
import UIKit

/// Soft HT SoftDoseSyringeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoseSyringeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAWBlooms(on: root)
        addBAWStems(on: root)
        addBAWLeaves(on: root)
        addBAWBees(on: root)
        addBAWDew(on: root)
        addBAWGrass(on: root)
        addBAWButterfly(on: root)
        addBAWStone(on: root)
        addBAWSoil(on: root)
        addBAWCloth(on: root)
        addBAWBase(on: root)
        addBAWShadow(on: root)
        polishSoftDoseSyringeMossCrestMaterials(on: root)
    }

    private static func addBAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoseSyringeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAWStems(on root: SCNNode) {
        if root.childNode(withName: "htBAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoseSyringeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoseSyringeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAWBees(on root: SCNNode) {
        if root.childNode(withName: "htBAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoseSyringeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAWDew(on root: SCNNode) {
        if root.childNode(withName: "htBAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoseSyringeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoseSyringeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoseSyringeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAWStone(on root: SCNNode) {
        if root.childNode(withName: "htBAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoseSyringeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoseSyringeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoseSyringeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAWBase(on root: SCNNode) {
        if root.childNode(withName: "htBAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoseSyringeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAWShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDoseSyringeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoseSyringeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
