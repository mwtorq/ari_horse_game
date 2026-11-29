import SceneKit
import UIKit

/// Soft HT SoftIvyBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIvyBushLook3D {

    static func applyAll(on root: SCNNode) {
        addSibBlooms(on: root)
        addSibStems(on: root)
        addSibLeaves(on: root)
        addSibBees(on: root)
        addSibDew(on: root)
        addSibGrass(on: root)
        addSibButterfly(on: root)
        addSibStone(on: root)
        addSibSoil(on: root)
        addSibCloth(on: root)
        addSibBase(on: root)
        addSibShadow(on: root)
        polishSoftIvyBushMaterials(on: root)
    }

    private static func addSibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIvyBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSibStems(on root: SCNNode) {
        if root.childNode(withName: "htSibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIvyBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIvyBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSibBees(on root: SCNNode) {
        if root.childNode(withName: "htSibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIvyBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSibDew(on root: SCNNode) {
        if root.childNode(withName: "htSibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIvyBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSibGrass(on root: SCNNode) {
        if root.childNode(withName: "htSibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIvyBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIvyBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSibStone(on root: SCNNode) {
        if root.childNode(withName: "htSibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIvyBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSibSoil(on root: SCNNode) {
        if root.childNode(withName: "htSibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIvyBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSibCloth(on root: SCNNode) {
        if root.childNode(withName: "htSibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIvyBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSibBase(on root: SCNNode) {
        if root.childNode(withName: "htSibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIvyBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSibShadow(on root: SCNNode) {
        if root.childNode(withName: "htSibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSibShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIvyBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIvyBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
