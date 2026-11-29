import SceneKit
import UIKit

/// Soft HT SoftNasturtiumRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNasturtiumRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIMBlooms(on: root)
        addAIMStems(on: root)
        addAIMLeaves(on: root)
        addAIMBees(on: root)
        addAIMDew(on: root)
        addAIMGrass(on: root)
        addAIMButterfly(on: root)
        addAIMStone(on: root)
        addAIMSoil(on: root)
        addAIMCloth(on: root)
        addAIMBase(on: root)
        addAIMShadow(on: root)
        polishSoftNasturtiumRowMossCrestMaterials(on: root)
    }

    private static func addAIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNasturtiumRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIMStems(on root: SCNNode) {
        if root.childNode(withName: "htAIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNasturtiumRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNasturtiumRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIMBees(on root: SCNNode) {
        if root.childNode(withName: "htAIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNasturtiumRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIMDew(on root: SCNNode) {
        if root.childNode(withName: "htAIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNasturtiumRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNasturtiumRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNasturtiumRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIMStone(on root: SCNNode) {
        if root.childNode(withName: "htAIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNasturtiumRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNasturtiumRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNasturtiumRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIMBase(on root: SCNNode) {
        if root.childNode(withName: "htAIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNasturtiumRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNasturtiumRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNasturtiumRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
