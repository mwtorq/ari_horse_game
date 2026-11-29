import SceneKit
import UIKit

/// Soft HT SoftFileSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFileSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEJBlooms(on: root)
        addCEJStems(on: root)
        addCEJLeaves(on: root)
        addCEJBees(on: root)
        addCEJDew(on: root)
        addCEJGrass(on: root)
        addCEJButterfly(on: root)
        addCEJStone(on: root)
        addCEJSoil(on: root)
        addCEJCloth(on: root)
        addCEJBase(on: root)
        addCEJShadow(on: root)
        polishSoftFileSetMossCrestMaterials(on: root)
    }

    private static func addCEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFileSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEJStems(on root: SCNNode) {
        if root.childNode(withName: "htCEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFileSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFileSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEJBees(on root: SCNNode) {
        if root.childNode(withName: "htCEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFileSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEJDew(on root: SCNNode) {
        if root.childNode(withName: "htCEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFileSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFileSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFileSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEJStone(on root: SCNNode) {
        if root.childNode(withName: "htCEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFileSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFileSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFileSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEJBase(on root: SCNNode) {
        if root.childNode(withName: "htCEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFileSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFileSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFileSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
