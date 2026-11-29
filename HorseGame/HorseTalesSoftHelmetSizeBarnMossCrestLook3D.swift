import SceneKit
import UIKit

/// Soft HT SoftHelmetSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDBBlooms(on: root)
        addIDBStems(on: root)
        addIDBLeaves(on: root)
        addIDBBees(on: root)
        addIDBDew(on: root)
        addIDBGrass(on: root)
        addIDBButterfly(on: root)
        addIDBStone(on: root)
        addIDBSoil(on: root)
        addIDBCloth(on: root)
        addIDBBase(on: root)
        addIDBShadow(on: root)
        polishSoftHelmetSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDBStems(on root: SCNNode) {
        if root.childNode(withName: "htIDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDBBees(on root: SCNNode) {
        if root.childNode(withName: "htIDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDBDew(on root: SCNNode) {
        if root.childNode(withName: "htIDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDBStone(on root: SCNNode) {
        if root.childNode(withName: "htIDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDBBase(on root: SCNNode) {
        if root.childNode(withName: "htIDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHelmetSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
