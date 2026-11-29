import SceneKit
import UIKit

/// Soft HT SoftCobanWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCobanWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIJBlooms(on: root)
        addCIJStems(on: root)
        addCIJLeaves(on: root)
        addCIJBees(on: root)
        addCIJDew(on: root)
        addCIJGrass(on: root)
        addCIJButterfly(on: root)
        addCIJStone(on: root)
        addCIJSoil(on: root)
        addCIJCloth(on: root)
        addCIJBase(on: root)
        addCIJShadow(on: root)
        polishSoftCobanWrapMossCrestMaterials(on: root)
    }

    private static func addCIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCobanWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIJStems(on root: SCNNode) {
        if root.childNode(withName: "htCIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCobanWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCobanWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIJBees(on root: SCNNode) {
        if root.childNode(withName: "htCIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCobanWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIJDew(on root: SCNNode) {
        if root.childNode(withName: "htCIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCobanWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCobanWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCobanWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIJStone(on root: SCNNode) {
        if root.childNode(withName: "htCIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCobanWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobanWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobanWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIJBase(on root: SCNNode) {
        if root.childNode(withName: "htCIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobanWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobanWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCobanWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
