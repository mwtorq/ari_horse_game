import SceneKit
import UIKit

/// Soft HT SoftStableTackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableTackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRJBlooms(on: root)
        addGRJStems(on: root)
        addGRJLeaves(on: root)
        addGRJBees(on: root)
        addGRJDew(on: root)
        addGRJGrass(on: root)
        addGRJButterfly(on: root)
        addGRJStone(on: root)
        addGRJSoil(on: root)
        addGRJCloth(on: root)
        addGRJBase(on: root)
        addGRJShadow(on: root)
        polishSoftStableTackMossCrestMaterials(on: root)
    }

    private static func addGRJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableTackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRJStems(on root: SCNNode) {
        if root.childNode(withName: "htGRJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableTackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableTackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRJBees(on root: SCNNode) {
        if root.childNode(withName: "htGRJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableTackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRJDew(on root: SCNNode) {
        if root.childNode(withName: "htGRJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableTackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableTackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableTackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRJStone(on root: SCNNode) {
        if root.childNode(withName: "htGRJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableTackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableTackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableTackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRJBase(on root: SCNNode) {
        if root.childNode(withName: "htGRJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableTackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableTackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableTackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
