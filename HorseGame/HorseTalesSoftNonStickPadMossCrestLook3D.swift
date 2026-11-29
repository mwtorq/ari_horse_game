import SceneKit
import UIKit

/// Soft HT SoftNonStickPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNonStickPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIMBlooms(on: root)
        addCIMStems(on: root)
        addCIMLeaves(on: root)
        addCIMBees(on: root)
        addCIMDew(on: root)
        addCIMGrass(on: root)
        addCIMButterfly(on: root)
        addCIMStone(on: root)
        addCIMSoil(on: root)
        addCIMCloth(on: root)
        addCIMBase(on: root)
        addCIMShadow(on: root)
        polishSoftNonStickPadMossCrestMaterials(on: root)
    }

    private static func addCIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNonStickPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIMStems(on root: SCNNode) {
        if root.childNode(withName: "htCIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNonStickPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNonStickPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIMBees(on root: SCNNode) {
        if root.childNode(withName: "htCIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNonStickPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIMDew(on root: SCNNode) {
        if root.childNode(withName: "htCIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNonStickPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNonStickPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNonStickPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIMStone(on root: SCNNode) {
        if root.childNode(withName: "htCIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNonStickPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNonStickPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNonStickPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIMBase(on root: SCNNode) {
        if root.childNode(withName: "htCIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNonStickPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNonStickPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNonStickPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
