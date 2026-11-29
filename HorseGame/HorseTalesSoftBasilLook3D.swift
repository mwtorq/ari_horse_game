import SceneKit
import UIKit

/// Soft HT SoftBasil accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasilLook3D {

    static func applyAll(on root: SCNNode) {
        addSbaBlooms(on: root)
        addSbaStems(on: root)
        addSbaLeaves(on: root)
        addSbaBees(on: root)
        addSbaDew(on: root)
        addSbaGrass(on: root)
        addSbaButterfly(on: root)
        addSbaStone(on: root)
        addSbaSoil(on: root)
        addSbaCloth(on: root)
        addSbaBase(on: root)
        addSbaShadow(on: root)
        polishSoftBasilMaterials(on: root)
    }

    private static func addSbaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasilBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbaStems(on root: SCNNode) {
        if root.childNode(withName: "htSbaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasilStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasilLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbaBees(on root: SCNNode) {
        if root.childNode(withName: "htSbaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasilBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbaDew(on root: SCNNode) {
        if root.childNode(withName: "htSbaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasilDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasilGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasilButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbaStone(on root: SCNNode) {
        if root.childNode(withName: "htSbaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasilStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbaBase(on root: SCNNode) {
        if root.childNode(withName: "htSbaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBasilShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasilMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
