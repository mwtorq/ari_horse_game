import SceneKit
import UIKit

/// Soft HT SoftBoxCanyonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoxCanyonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTyeBlooms(on: root)
        addTyeStems(on: root)
        addTyeLeaves(on: root)
        addTyeBees(on: root)
        addTyeDew(on: root)
        addTyeGrass(on: root)
        addTyeButterfly(on: root)
        addTyeStone(on: root)
        addTyeSoil(on: root)
        addTyeCloth(on: root)
        addTyeBase(on: root)
        addTyeShadow(on: root)
        polishSoftBoxCanyonMossCrestMaterials(on: root)
    }

    private static func addTyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoxCanyonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyeStems(on root: SCNNode) {
        if root.childNode(withName: "htTyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoxCanyonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoxCanyonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTyeBees(on root: SCNNode) {
        if root.childNode(withName: "htTyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoxCanyonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyeDew(on root: SCNNode) {
        if root.childNode(withName: "htTyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoxCanyonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htTyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoxCanyonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoxCanyonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTyeStone(on root: SCNNode) {
        if root.childNode(withName: "htTyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoxCanyonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htTyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxCanyonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htTyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxCanyonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyeBase(on root: SCNNode) {
        if root.childNode(withName: "htTyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxCanyonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htTyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTyeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxCanyonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoxCanyonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
