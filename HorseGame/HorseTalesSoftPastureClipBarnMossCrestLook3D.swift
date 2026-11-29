import SceneKit
import UIKit

/// Soft HT SoftPastureClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZJBlooms(on: root)
        addGZJStems(on: root)
        addGZJLeaves(on: root)
        addGZJBees(on: root)
        addGZJDew(on: root)
        addGZJGrass(on: root)
        addGZJButterfly(on: root)
        addGZJStone(on: root)
        addGZJSoil(on: root)
        addGZJCloth(on: root)
        addGZJBase(on: root)
        addGZJShadow(on: root)
        polishSoftPastureClipBarnMossCrestMaterials(on: root)
    }

    private static func addGZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZJStems(on root: SCNNode) {
        if root.childNode(withName: "htGZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZJBees(on root: SCNNode) {
        if root.childNode(withName: "htGZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZJDew(on root: SCNNode) {
        if root.childNode(withName: "htGZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZJStone(on root: SCNNode) {
        if root.childNode(withName: "htGZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZJBase(on root: SCNNode) {
        if root.childNode(withName: "htGZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPastureClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
