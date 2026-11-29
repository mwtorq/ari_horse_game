import SceneKit
import UIKit

/// Soft HT SoftDoseSyringeShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoseSyringeShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBEBlooms(on: root)
        addGBEStems(on: root)
        addGBELeaves(on: root)
        addGBEBees(on: root)
        addGBEDew(on: root)
        addGBEGrass(on: root)
        addGBEButterfly(on: root)
        addGBEStone(on: root)
        addGBESoil(on: root)
        addGBECloth(on: root)
        addGBEBase(on: root)
        addGBEShadow(on: root)
        polishSoftDoseSyringeShowMossCrestMaterials(on: root)
    }

    private static func addGBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoseSyringeShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBEStems(on root: SCNNode) {
        if root.childNode(withName: "htGBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoseSyringeShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoseSyringeShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBEBees(on root: SCNNode) {
        if root.childNode(withName: "htGBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoseSyringeShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBEDew(on root: SCNNode) {
        if root.childNode(withName: "htGBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoseSyringeShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoseSyringeShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoseSyringeShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBEStone(on root: SCNNode) {
        if root.childNode(withName: "htGBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoseSyringeShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBESoil(on root: SCNNode) {
        if root.childNode(withName: "htGBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoseSyringeShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBECloth(on root: SCNNode) {
        if root.childNode(withName: "htGBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoseSyringeShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBEBase(on root: SCNNode) {
        if root.childNode(withName: "htGBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoseSyringeShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoseSyringeShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoseSyringeShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
