import SceneKit
import UIKit

/// Soft HT SoftChiveRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiveRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHOBlooms(on: root)
        addAHOStems(on: root)
        addAHOLeaves(on: root)
        addAHOBees(on: root)
        addAHODew(on: root)
        addAHOGrass(on: root)
        addAHOButterfly(on: root)
        addAHOStone(on: root)
        addAHOSoil(on: root)
        addAHOCloth(on: root)
        addAHOBase(on: root)
        addAHOShadow(on: root)
        polishSoftChiveRowMossCrestMaterials(on: root)
    }

    private static func addAHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiveRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHOStems(on root: SCNNode) {
        if root.childNode(withName: "htAHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiveRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiveRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHOBees(on root: SCNNode) {
        if root.childNode(withName: "htAHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiveRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHODew(on root: SCNNode) {
        if root.childNode(withName: "htAHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiveRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiveRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiveRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHOStone(on root: SCNNode) {
        if root.childNode(withName: "htAHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiveRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiveRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiveRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHOBase(on root: SCNNode) {
        if root.childNode(withName: "htAHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiveRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiveRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiveRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
