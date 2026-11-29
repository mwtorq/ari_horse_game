import SceneKit
import UIKit

/// Soft HT SoftRaspberrySlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaspberrySlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOpwBlooms(on: root)
        addOpwStems(on: root)
        addOpwLeaves(on: root)
        addOpwBees(on: root)
        addOpwDew(on: root)
        addOpwGrass(on: root)
        addOpwButterfly(on: root)
        addOpwStone(on: root)
        addOpwSoil(on: root)
        addOpwCloth(on: root)
        addOpwBase(on: root)
        addOpwShadow(on: root)
        polishSoftRaspberrySlimeCrestMaterials(on: root)
    }

    private static func addOpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaspberrySlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpwStems(on root: SCNNode) {
        if root.childNode(withName: "htOpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaspberrySlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaspberrySlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOpwBees(on root: SCNNode) {
        if root.childNode(withName: "htOpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaspberrySlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpwDew(on root: SCNNode) {
        if root.childNode(withName: "htOpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaspberrySlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htOpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaspberrySlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaspberrySlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpwStone(on root: SCNNode) {
        if root.childNode(withName: "htOpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaspberrySlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htOpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspberrySlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htOpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspberrySlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpwBase(on root: SCNNode) {
        if root.childNode(withName: "htOpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspberrySlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htOpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspberrySlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaspberrySlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
