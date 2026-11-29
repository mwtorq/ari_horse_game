import SceneKit
import UIKit

/// Soft HT SoftSzechuanPepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSzechuanPepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSzpBlooms(on: root)
        addSzpStems(on: root)
        addSzpLeaves(on: root)
        addSzpBees(on: root)
        addSzpDew(on: root)
        addSzpGrass(on: root)
        addSzpButterfly(on: root)
        addSzpStone(on: root)
        addSzpSoil(on: root)
        addSzpCloth(on: root)
        addSzpBase(on: root)
        addSzpShadow(on: root)
        polishSoftSzechuanPepperCrestMaterials(on: root)
    }

    private static func addSzpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSzpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSzechuanPepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzpStems(on root: SCNNode) {
        if root.childNode(withName: "htSzpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSzechuanPepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSzpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSzechuanPepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSzpBees(on root: SCNNode) {
        if root.childNode(withName: "htSzpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSzechuanPepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzpDew(on root: SCNNode) {
        if root.childNode(withName: "htSzpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSzechuanPepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSzpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSzpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSzechuanPepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSzpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSzpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSzechuanPepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzpStone(on root: SCNNode) {
        if root.childNode(withName: "htSzpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSzechuanPepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSzpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSzechuanPepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSzpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSzechuanPepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzpBase(on root: SCNNode) {
        if root.childNode(withName: "htSzpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSzechuanPepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSzpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSzechuanPepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSzechuanPepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
