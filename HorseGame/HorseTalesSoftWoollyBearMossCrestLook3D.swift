import SceneKit
import UIKit

/// Soft HT SoftWoollyBearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoollyBearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNvmBlooms(on: root)
        addNvmStems(on: root)
        addNvmLeaves(on: root)
        addNvmBees(on: root)
        addNvmDew(on: root)
        addNvmGrass(on: root)
        addNvmButterfly(on: root)
        addNvmStone(on: root)
        addNvmSoil(on: root)
        addNvmCloth(on: root)
        addNvmBase(on: root)
        addNvmShadow(on: root)
        polishSoftWoollyBearMossCrestMaterials(on: root)
    }

    private static func addNvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoollyBearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNvmStems(on root: SCNNode) {
        if root.childNode(withName: "htNvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoollyBearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoollyBearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNvmBees(on root: SCNNode) {
        if root.childNode(withName: "htNvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoollyBearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNvmDew(on root: SCNNode) {
        if root.childNode(withName: "htNvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoollyBearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htNvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoollyBearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoollyBearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNvmStone(on root: SCNNode) {
        if root.childNode(withName: "htNvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoollyBearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htNvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoollyBearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htNvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoollyBearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNvmBase(on root: SCNNode) {
        if root.childNode(withName: "htNvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoollyBearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htNvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNvmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoollyBearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoollyBearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
