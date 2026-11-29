import SceneKit
import UIKit

/// Soft HT SoftMartingaleClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYJBlooms(on: root)
        addHYJStems(on: root)
        addHYJLeaves(on: root)
        addHYJBees(on: root)
        addHYJDew(on: root)
        addHYJGrass(on: root)
        addHYJButterfly(on: root)
        addHYJStone(on: root)
        addHYJSoil(on: root)
        addHYJCloth(on: root)
        addHYJBase(on: root)
        addHYJShadow(on: root)
        polishSoftMartingaleClipMossCrestMaterials(on: root)
    }

    private static func addHYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYJStems(on root: SCNNode) {
        if root.childNode(withName: "htHYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYJBees(on root: SCNNode) {
        if root.childNode(withName: "htHYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYJDew(on root: SCNNode) {
        if root.childNode(withName: "htHYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYJStone(on root: SCNNode) {
        if root.childNode(withName: "htHYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYJBase(on root: SCNNode) {
        if root.childNode(withName: "htHYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
