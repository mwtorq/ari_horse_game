import SceneKit
import UIKit

/// Soft HT SoftParsnip accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParsnipLook3D {

    static func applyAll(on root: SCNNode) {
        addPspBlooms(on: root)
        addPspStems(on: root)
        addPspLeaves(on: root)
        addPspBees(on: root)
        addPspDew(on: root)
        addPspGrass(on: root)
        addPspButterfly(on: root)
        addPspStone(on: root)
        addPspSoil(on: root)
        addPspCloth(on: root)
        addPspBase(on: root)
        addPspShadow(on: root)
        polishSoftParsnipMaterials(on: root)
    }

    private static func addPspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softParsnipBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPspStems(on root: SCNNode) {
        if root.childNode(withName: "htPspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softParsnipStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softParsnipLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPspBees(on root: SCNNode) {
        if root.childNode(withName: "htPspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softParsnipBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPspDew(on root: SCNNode) {
        if root.childNode(withName: "htPspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softParsnipDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPspGrass(on root: SCNNode) {
        if root.childNode(withName: "htPspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softParsnipGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softParsnipButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPspStone(on root: SCNNode) {
        if root.childNode(withName: "htPspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softParsnipStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPspSoil(on root: SCNNode) {
        if root.childNode(withName: "htPspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPspCloth(on root: SCNNode) {
        if root.childNode(withName: "htPspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPspBase(on root: SCNNode) {
        if root.childNode(withName: "htPspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPspShadow(on root: SCNNode) {
        if root.childNode(withName: "htPspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPspShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsnipShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParsnipMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
