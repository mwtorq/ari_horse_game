import SceneKit
import UIKit

/// Soft HT SoftSlideBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlideBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBXBlooms(on: root)
        addGBXStems(on: root)
        addGBXLeaves(on: root)
        addGBXBees(on: root)
        addGBXDew(on: root)
        addGBXGrass(on: root)
        addGBXButterfly(on: root)
        addGBXStone(on: root)
        addGBXSoil(on: root)
        addGBXCloth(on: root)
        addGBXBase(on: root)
        addGBXShadow(on: root)
        polishSoftSlideBoxBarnMossCrestMaterials(on: root)
    }

    private static func addGBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlideBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBXStems(on root: SCNNode) {
        if root.childNode(withName: "htGBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlideBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlideBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBXBees(on root: SCNNode) {
        if root.childNode(withName: "htGBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlideBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBXDew(on root: SCNNode) {
        if root.childNode(withName: "htGBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlideBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlideBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlideBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBXStone(on root: SCNNode) {
        if root.childNode(withName: "htGBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlideBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlideBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlideBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBXBase(on root: SCNNode) {
        if root.childNode(withName: "htGBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlideBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlideBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlideBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
