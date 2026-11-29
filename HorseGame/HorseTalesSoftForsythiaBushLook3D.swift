import SceneKit
import UIKit

/// Soft HT SoftForsythiaBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForsythiaBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSfbBlooms(on: root)
        addSfbStems(on: root)
        addSfbLeaves(on: root)
        addSfbBees(on: root)
        addSfbDew(on: root)
        addSfbGrass(on: root)
        addSfbButterfly(on: root)
        addSfbStone(on: root)
        addSfbSoil(on: root)
        addSfbCloth(on: root)
        addSfbBase(on: root)
        addSfbShadow(on: root)
        polishSoftForsythiaBushMaterials(on: root)
    }

    private static func addSfbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softForsythiaBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfbStems(on root: SCNNode) {
        if root.childNode(withName: "htSfbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softForsythiaBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softForsythiaBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfbBees(on root: SCNNode) {
        if root.childNode(withName: "htSfbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softForsythiaBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfbDew(on root: SCNNode) {
        if root.childNode(withName: "htSfbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softForsythiaBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softForsythiaBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softForsythiaBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfbStone(on root: SCNNode) {
        if root.childNode(withName: "htSfbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softForsythiaBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForsythiaBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForsythiaBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfbBase(on root: SCNNode) {
        if root.childNode(withName: "htSfbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForsythiaBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForsythiaBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForsythiaBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
