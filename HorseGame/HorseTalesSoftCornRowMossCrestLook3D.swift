import SceneKit
import UIKit

/// Soft HT SoftCornRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJSBlooms(on: root)
        addAJSStems(on: root)
        addAJSLeaves(on: root)
        addAJSBees(on: root)
        addAJSDew(on: root)
        addAJSGrass(on: root)
        addAJSButterfly(on: root)
        addAJSStone(on: root)
        addAJSSoil(on: root)
        addAJSCloth(on: root)
        addAJSBase(on: root)
        addAJSShadow(on: root)
        polishSoftCornRowMossCrestMaterials(on: root)
    }

    private static func addAJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJSStems(on root: SCNNode) {
        if root.childNode(withName: "htAJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJSBees(on root: SCNNode) {
        if root.childNode(withName: "htAJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJSDew(on root: SCNNode) {
        if root.childNode(withName: "htAJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJSStone(on root: SCNNode) {
        if root.childNode(withName: "htAJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJSBase(on root: SCNNode) {
        if root.childNode(withName: "htAJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
