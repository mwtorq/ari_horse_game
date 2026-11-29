import SceneKit
import UIKit

/// Soft HT SoftAnnouncerBoothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnnouncerBoothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJIBlooms(on: root)
        addGJIStems(on: root)
        addGJILeaves(on: root)
        addGJIBees(on: root)
        addGJIDew(on: root)
        addGJIGrass(on: root)
        addGJIButterfly(on: root)
        addGJIStone(on: root)
        addGJISoil(on: root)
        addGJICloth(on: root)
        addGJIBase(on: root)
        addGJIShadow(on: root)
        polishSoftAnnouncerBoothMossCrestMaterials(on: root)
    }

    private static func addGJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnnouncerBoothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJIStems(on root: SCNNode) {
        if root.childNode(withName: "htGJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnnouncerBoothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnnouncerBoothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJIBees(on root: SCNNode) {
        if root.childNode(withName: "htGJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnnouncerBoothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJIDew(on root: SCNNode) {
        if root.childNode(withName: "htGJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnnouncerBoothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnnouncerBoothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnnouncerBoothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJIStone(on root: SCNNode) {
        if root.childNode(withName: "htGJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnnouncerBoothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJISoil(on root: SCNNode) {
        if root.childNode(withName: "htGJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnnouncerBoothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJICloth(on root: SCNNode) {
        if root.childNode(withName: "htGJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnnouncerBoothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJIBase(on root: SCNNode) {
        if root.childNode(withName: "htGJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnnouncerBoothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnnouncerBoothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnnouncerBoothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
