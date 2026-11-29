import SceneKit
import UIKit

/// Soft HT SoftHammerRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHammerRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOibBlooms(on: root)
        addOibStems(on: root)
        addOibLeaves(on: root)
        addOibBees(on: root)
        addOibDew(on: root)
        addOibGrass(on: root)
        addOibButterfly(on: root)
        addOibStone(on: root)
        addOibSoil(on: root)
        addOibCloth(on: root)
        addOibBase(on: root)
        addOibShadow(on: root)
        polishSoftHammerRackMossCrestMaterials(on: root)
    }

    private static func addOibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHammerRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOibStems(on root: SCNNode) {
        if root.childNode(withName: "htOibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHammerRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHammerRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOibBees(on root: SCNNode) {
        if root.childNode(withName: "htOibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHammerRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOibDew(on root: SCNNode) {
        if root.childNode(withName: "htOibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHammerRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOibGrass(on root: SCNNode) {
        if root.childNode(withName: "htOibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHammerRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHammerRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOibStone(on root: SCNNode) {
        if root.childNode(withName: "htOibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHammerRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOibSoil(on root: SCNNode) {
        if root.childNode(withName: "htOibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammerRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOibCloth(on root: SCNNode) {
        if root.childNode(withName: "htOibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammerRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOibBase(on root: SCNNode) {
        if root.childNode(withName: "htOibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammerRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOibShadow(on root: SCNNode) {
        if root.childNode(withName: "htOibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOibShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammerRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHammerRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
