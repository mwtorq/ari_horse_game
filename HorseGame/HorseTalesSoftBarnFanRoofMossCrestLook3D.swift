import SceneKit
import UIKit

/// Soft HT SoftBarnFanRoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnFanRoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOEBlooms(on: root)
        addGOEStems(on: root)
        addGOELeaves(on: root)
        addGOEBees(on: root)
        addGOEDew(on: root)
        addGOEGrass(on: root)
        addGOEButterfly(on: root)
        addGOEStone(on: root)
        addGOESoil(on: root)
        addGOECloth(on: root)
        addGOEBase(on: root)
        addGOEShadow(on: root)
        polishSoftBarnFanRoofMossCrestMaterials(on: root)
    }

    private static func addGOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnFanRoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOEStems(on root: SCNNode) {
        if root.childNode(withName: "htGOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnFanRoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnFanRoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOEBees(on root: SCNNode) {
        if root.childNode(withName: "htGOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnFanRoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOEDew(on root: SCNNode) {
        if root.childNode(withName: "htGOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnFanRoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnFanRoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnFanRoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOEStone(on root: SCNNode) {
        if root.childNode(withName: "htGOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnFanRoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOESoil(on root: SCNNode) {
        if root.childNode(withName: "htGOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFanRoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOECloth(on root: SCNNode) {
        if root.childNode(withName: "htGOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFanRoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOEBase(on root: SCNNode) {
        if root.childNode(withName: "htGOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFanRoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnFanRoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnFanRoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
