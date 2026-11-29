import SceneKit
import UIKit

/// Soft HT SoftMouthWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMouthWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEJBlooms(on: root)
        addGEJStems(on: root)
        addGEJLeaves(on: root)
        addGEJBees(on: root)
        addGEJDew(on: root)
        addGEJGrass(on: root)
        addGEJButterfly(on: root)
        addGEJStone(on: root)
        addGEJSoil(on: root)
        addGEJCloth(on: root)
        addGEJBase(on: root)
        addGEJShadow(on: root)
        polishSoftMouthWashBarnMossCrestMaterials(on: root)
    }

    private static func addGEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMouthWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEJStems(on root: SCNNode) {
        if root.childNode(withName: "htGEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMouthWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMouthWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEJBees(on root: SCNNode) {
        if root.childNode(withName: "htGEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMouthWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEJDew(on root: SCNNode) {
        if root.childNode(withName: "htGEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMouthWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMouthWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMouthWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEJStone(on root: SCNNode) {
        if root.childNode(withName: "htGEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMouthWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMouthWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMouthWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEJBase(on root: SCNNode) {
        if root.childNode(withName: "htGEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMouthWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMouthWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMouthWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
