import SceneKit
import UIKit

/// Soft HT SoftNumberClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMJBlooms(on: root)
        addIMJStems(on: root)
        addIMJLeaves(on: root)
        addIMJBees(on: root)
        addIMJDew(on: root)
        addIMJGrass(on: root)
        addIMJButterfly(on: root)
        addIMJStone(on: root)
        addIMJSoil(on: root)
        addIMJCloth(on: root)
        addIMJBase(on: root)
        addIMJShadow(on: root)
        polishSoftNumberClipBarnMossCrestMaterials(on: root)
    }

    private static func addIMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMJStems(on root: SCNNode) {
        if root.childNode(withName: "htIMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMJBees(on root: SCNNode) {
        if root.childNode(withName: "htIMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMJDew(on root: SCNNode) {
        if root.childNode(withName: "htIMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMJStone(on root: SCNNode) {
        if root.childNode(withName: "htIMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMJBase(on root: SCNNode) {
        if root.childNode(withName: "htIMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
