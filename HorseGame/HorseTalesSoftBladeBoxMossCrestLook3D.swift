import SceneKit
import UIKit

/// Soft HT SoftBladeBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBladeBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJSBlooms(on: root)
        addCJSStems(on: root)
        addCJSLeaves(on: root)
        addCJSBees(on: root)
        addCJSDew(on: root)
        addCJSGrass(on: root)
        addCJSButterfly(on: root)
        addCJSStone(on: root)
        addCJSSoil(on: root)
        addCJSCloth(on: root)
        addCJSBase(on: root)
        addCJSShadow(on: root)
        polishSoftBladeBoxMossCrestMaterials(on: root)
    }

    private static func addCJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBladeBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJSStems(on root: SCNNode) {
        if root.childNode(withName: "htCJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBladeBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBladeBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJSBees(on root: SCNNode) {
        if root.childNode(withName: "htCJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBladeBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJSDew(on root: SCNNode) {
        if root.childNode(withName: "htCJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBladeBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBladeBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBladeBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJSStone(on root: SCNNode) {
        if root.childNode(withName: "htCJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBladeBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladeBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladeBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJSBase(on root: SCNNode) {
        if root.childNode(withName: "htCJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladeBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBladeBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBladeBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
