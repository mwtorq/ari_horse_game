import SceneKit
import UIKit

/// Soft HT SoftPoppySeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoppySeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPptBlooms(on: root)
        addPptStems(on: root)
        addPptLeaves(on: root)
        addPptBees(on: root)
        addPptDew(on: root)
        addPptGrass(on: root)
        addPptButterfly(on: root)
        addPptStone(on: root)
        addPptSoil(on: root)
        addPptCloth(on: root)
        addPptBase(on: root)
        addPptShadow(on: root)
        polishSoftPoppySeedCrestMaterials(on: root)
    }

    private static func addPptBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPptBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoppySeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPptStems(on root: SCNNode) {
        if root.childNode(withName: "htPptStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoppySeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPptLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPptLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoppySeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPptBees(on root: SCNNode) {
        if root.childNode(withName: "htPptBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoppySeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPptDew(on root: SCNNode) {
        if root.childNode(withName: "htPptDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoppySeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPptGrass(on root: SCNNode) {
        if root.childNode(withName: "htPptGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoppySeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPptButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPptButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoppySeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPptStone(on root: SCNNode) {
        if root.childNode(withName: "htPptStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoppySeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPptSoil(on root: SCNNode) {
        if root.childNode(withName: "htPptSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPptCloth(on root: SCNNode) {
        if root.childNode(withName: "htPptCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPptBase(on root: SCNNode) {
        if root.childNode(withName: "htPptBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPptShadow(on root: SCNNode) {
        if root.childNode(withName: "htPptShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPptShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoppySeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoppySeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
