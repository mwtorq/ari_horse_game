import SceneKit
import UIKit

/// Soft HT SoftDelicata accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDelicataLook3D {

    static func applyAll(on root: SCNNode) {{

        addSdlBlooms(on: root)
        addSdlStems(on: root)
        addSdlLeaves(on: root)
        addSdlBees(on: root)
        addSdlDew(on: root)
        addSdlGrass(on: root)
        addSdlButterfly(on: root)
        addSdlStone(on: root)
        addSdlSoil(on: root)
        addSdlCloth(on: root)
        addSdlBase(on: root)
        addSdlShadow(on: root)
        polishSoftDelicataMaterials(on: root)
    }

    private static func addSdlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDelicataBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdlStems(on root: SCNNode) {
        if root.childNode(withName: "htSdlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDelicataStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDelicataLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdlBees(on root: SCNNode) {
        if root.childNode(withName: "htSdlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDelicataBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdlDew(on root: SCNNode) {
        if root.childNode(withName: "htSdlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDelicataDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdlGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDelicataGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDelicataButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdlStone(on root: SCNNode) {
        if root.childNode(withName: "htSdlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDelicataStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdlSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDelicataSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdlCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDelicataCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdlBase(on root: SCNNode) {
        if root.childNode(withName: "htSdlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDelicataBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdlShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDelicataShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDelicataMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
