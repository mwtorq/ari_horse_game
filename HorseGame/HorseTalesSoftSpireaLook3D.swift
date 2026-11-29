import SceneKit
import UIKit

/// Soft HT SoftSpirea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpireaLook3D {

    static func applyAll(on root: SCNNode) {
        addSspBlooms(on: root)
        addSspStems(on: root)
        addSspLeaves(on: root)
        addSspBees(on: root)
        addSspDew(on: root)
        addSspGrass(on: root)
        addSspButterfly(on: root)
        addSspStone(on: root)
        addSspSoil(on: root)
        addSspCloth(on: root)
        addSspBase(on: root)
        addSspShadow(on: root)
        polishSoftSpireaMaterials(on: root)
    }

    private static func addSspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpireaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSspStems(on root: SCNNode) {
        if root.childNode(withName: "htSspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpireaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpireaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSspBees(on root: SCNNode) {
        if root.childNode(withName: "htSspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpireaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSspDew(on root: SCNNode) {
        if root.childNode(withName: "htSspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpireaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSspGrass(on root: SCNNode) {
        if root.childNode(withName: "htSspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpireaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpireaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSspStone(on root: SCNNode) {
        if root.childNode(withName: "htSspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpireaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSspSoil(on root: SCNNode) {
        if root.childNode(withName: "htSspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpireaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSspCloth(on root: SCNNode) {
        if root.childNode(withName: "htSspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpireaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSspBase(on root: SCNNode) {
        if root.childNode(withName: "htSspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpireaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSspShadow(on root: SCNNode) {
        if root.childNode(withName: "htSspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSspShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpireaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpireaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
