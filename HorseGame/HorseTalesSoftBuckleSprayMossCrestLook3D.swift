import SceneKit
import UIKit

/// Soft HT SoftBuckleSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOWBlooms(on: root)
        addKOWStems(on: root)
        addKOWLeaves(on: root)
        addKOWBees(on: root)
        addKOWDew(on: root)
        addKOWGrass(on: root)
        addKOWButterfly(on: root)
        addKOWStone(on: root)
        addKOWSoil(on: root)
        addKOWCloth(on: root)
        addKOWBase(on: root)
        addKOWShadow(on: root)
        polishSoftBuckleSprayMossCrestMaterials(on: root)
    }

    private static func addKOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOWStems(on root: SCNNode) {
        if root.childNode(withName: "htKOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOWBees(on root: SCNNode) {
        if root.childNode(withName: "htKOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOWDew(on root: SCNNode) {
        if root.childNode(withName: "htKOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOWStone(on root: SCNNode) {
        if root.childNode(withName: "htKOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOWBase(on root: SCNNode) {
        if root.childNode(withName: "htKOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
