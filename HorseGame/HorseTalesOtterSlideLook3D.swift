import SceneKit
import UIKit

/// Soft HT OtterSlide accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesOtterSlideLook3D {

    static func applyAll(on root: SCNNode) {
        addOttBlooms(on: root)
        addOttStems(on: root)
        addOttLeaves(on: root)
        addOttBees(on: root)
        addOttDew(on: root)
        addOttGrass(on: root)
        addOttButterfly(on: root)
        addOttStone(on: root)
        addOttSoil(on: root)
        addOttCloth(on: root)
        addOttBase(on: root)
        addOttShadow(on: root)
        polishOtterSlideMaterials(on: root)
    }

    private static func addOttBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOttBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.otterSlideBloom(index: i)
            b.position = SCNVector3(p.x + 0.15 + Float(i % 4) * 0.12, 0.08, p.z + 0.85 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOttStems(on root: SCNNode) {
        if root.childNode(withName: "htOttStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.otterSlideStem(index: i)
            st.position = SCNVector3(p.x + 0.15 + Float(i % 4) * 0.12, 0.04, p.z + 0.85 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOttLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOttLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.otterSlideLeaf(index: i)
            l.position = SCNVector3(p.x + 0.09999999999999999 + Float(i) * 0.12, 0.11, p.z + 0.7999999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOttBees(on root: SCNNode) {
        if root.childNode(withName: "htOttBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.otterSlideBee(index: i)
            b.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.16, p.z + 0.95)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOttDew(on root: SCNNode) {
        if root.childNode(withName: "htOttDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.otterSlideDew(index: i)
            d.position = SCNVector3(p.x + 0.2 + Float(i) * 0.08, 0.05, p.z + 0.9)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOttGrass(on root: SCNNode) {
        if root.childNode(withName: "htOttGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.otterSlideGrass(index: i)
            g.position = SCNVector3(p.x + 0.04999999999999999 + Float(i) * 0.1, 0.1, p.z + 0.75)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOttButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOttButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.otterSlideButterfly(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i) * 0.2, 0.22, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOttStone(on root: SCNNode) {
        if root.childNode(withName: "htOttStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.otterSlideStone(index: i)
            st.position = SCNVector3(p.x + 0.0 + Float(i) * 0.18, 0.05, p.z + 1.0)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOttSoil(on root: SCNNode) {
        if root.childNode(withName: "htOttSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.otterSlideSoil()
        so.position = SCNVector3(p.x + 0.3, 0.03, p.z + 0.9)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addOttCloth(on root: SCNNode) {
        if root.childNode(withName: "htOttCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.otterSlideCloth()
        c.position = SCNVector3(p.x + 0.3, 0.04, p.z + 0.9)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addOttBase(on root: SCNNode) {
        if root.childNode(withName: "htOttBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.otterSlideBase()
        b.position = SCNVector3(p.x + 0.3, 0.01, p.z + 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addOttShadow(on root: SCNNode) {
        if root.childNode(withName: "htOttShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOttShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.otterSlideShadow()
        sh.position = SCNVector3(p.x + 0.3, 0.005, p.z + 0.9)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishOtterSlideMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
