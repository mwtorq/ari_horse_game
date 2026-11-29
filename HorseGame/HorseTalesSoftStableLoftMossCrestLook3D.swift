import SceneKit
import UIKit

/// Soft HT SoftStableLoftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableLoftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQJBlooms(on: root)
        addGQJStems(on: root)
        addGQJLeaves(on: root)
        addGQJBees(on: root)
        addGQJDew(on: root)
        addGQJGrass(on: root)
        addGQJButterfly(on: root)
        addGQJStone(on: root)
        addGQJSoil(on: root)
        addGQJCloth(on: root)
        addGQJBase(on: root)
        addGQJShadow(on: root)
        polishSoftStableLoftMossCrestMaterials(on: root)
    }

    private static func addGQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableLoftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQJStems(on root: SCNNode) {
        if root.childNode(withName: "htGQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableLoftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableLoftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQJBees(on root: SCNNode) {
        if root.childNode(withName: "htGQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableLoftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQJDew(on root: SCNNode) {
        if root.childNode(withName: "htGQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableLoftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableLoftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableLoftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQJStone(on root: SCNNode) {
        if root.childNode(withName: "htGQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableLoftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQJBase(on root: SCNNode) {
        if root.childNode(withName: "htGQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableLoftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableLoftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
