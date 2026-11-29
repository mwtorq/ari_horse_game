import SceneKit
import UIKit

/// Soft HT SoftBowlLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBowlLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBoxBlooms(on: root)
        addBoxStems(on: root)
        addBoxLeaves(on: root)
        addBoxBees(on: root)
        addBoxDew(on: root)
        addBoxGrass(on: root)
        addBoxButterfly(on: root)
        addBoxStone(on: root)
        addBoxSoil(on: root)
        addBoxCloth(on: root)
        addBoxBase(on: root)
        addBoxShadow(on: root)
        polishSoftBowlLichenCrestMaterials(on: root)
    }

    private static func addBoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBowlLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoxStems(on root: SCNNode) {
        if root.childNode(withName: "htBoxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBowlLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBowlLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBoxBees(on root: SCNNode) {
        if root.childNode(withName: "htBoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBowlLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoxDew(on root: SCNNode) {
        if root.childNode(withName: "htBoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBowlLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBowlLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBowlLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoxStone(on root: SCNNode) {
        if root.childNode(withName: "htBoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBowlLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBowlLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBowlLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoxBase(on root: SCNNode) {
        if root.childNode(withName: "htBoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBowlLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBowlLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBowlLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
