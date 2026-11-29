import SceneKit
import UIKit

/// Soft HT SoftBlindCanyonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlindCanyonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUyeBlooms(on: root)
        addUyeStems(on: root)
        addUyeLeaves(on: root)
        addUyeBees(on: root)
        addUyeDew(on: root)
        addUyeGrass(on: root)
        addUyeButterfly(on: root)
        addUyeStone(on: root)
        addUyeSoil(on: root)
        addUyeCloth(on: root)
        addUyeBase(on: root)
        addUyeShadow(on: root)
        polishSoftBlindCanyonMossCrestMaterials(on: root)
    }

    private static func addUyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlindCanyonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyeStems(on root: SCNNode) {
        if root.childNode(withName: "htUyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlindCanyonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlindCanyonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUyeBees(on root: SCNNode) {
        if root.childNode(withName: "htUyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlindCanyonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyeDew(on root: SCNNode) {
        if root.childNode(withName: "htUyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlindCanyonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htUyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlindCanyonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlindCanyonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyeStone(on root: SCNNode) {
        if root.childNode(withName: "htUyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlindCanyonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htUyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlindCanyonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htUyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlindCanyonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyeBase(on root: SCNNode) {
        if root.childNode(withName: "htUyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlindCanyonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htUyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlindCanyonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlindCanyonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
