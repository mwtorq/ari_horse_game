import SceneKit
import UIKit

/// Soft HT SoftSideCanyonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideCanyonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVyeBlooms(on: root)
        addVyeStems(on: root)
        addVyeLeaves(on: root)
        addVyeBees(on: root)
        addVyeDew(on: root)
        addVyeGrass(on: root)
        addVyeButterfly(on: root)
        addVyeStone(on: root)
        addVyeSoil(on: root)
        addVyeCloth(on: root)
        addVyeBase(on: root)
        addVyeShadow(on: root)
        polishSoftSideCanyonMossCrestMaterials(on: root)
    }

    private static func addVyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideCanyonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyeStems(on root: SCNNode) {
        if root.childNode(withName: "htVyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideCanyonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideCanyonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVyeBees(on root: SCNNode) {
        if root.childNode(withName: "htVyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideCanyonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyeDew(on root: SCNNode) {
        if root.childNode(withName: "htVyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideCanyonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htVyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideCanyonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideCanyonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyeStone(on root: SCNNode) {
        if root.childNode(withName: "htVyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideCanyonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htVyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideCanyonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htVyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideCanyonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyeBase(on root: SCNNode) {
        if root.childNode(withName: "htVyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideCanyonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htVyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSideCanyonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideCanyonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
