import SceneKit
import UIKit

/// Soft HT SoftPoppySeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoppySeedLook3D {

    static func applyAll(on root: SCNNode) {
        addSpsBlooms(on: root)
        addSpsStems(on: root)
        addSpsLeaves(on: root)
        addSpsBees(on: root)
        addSpsDew(on: root)
        addSpsGrass(on: root)
        addSpsButterfly(on: root)
        addSpsStone(on: root)
        addSpsSoil(on: root)
        addSpsCloth(on: root)
        addSpsBase(on: root)
        addSpsShadow(on: root)
        polishSoftPoppySeedMaterials(on: root)
    }

    private static func addSpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoppySeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpsStems(on root: SCNNode) {
        if root.childNode(withName: "htSpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoppySeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoppySeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpsBees(on root: SCNNode) {
        if root.childNode(withName: "htSpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoppySeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpsDew(on root: SCNNode) {
        if root.childNode(withName: "htSpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoppySeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoppySeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoppySeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpsStone(on root: SCNNode) {
        if root.childNode(withName: "htSpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoppySeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpsBase(on root: SCNNode) {
        if root.childNode(withName: "htSpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoppySeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
