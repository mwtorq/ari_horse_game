import SceneKit
import UIKit

/// Soft HT SoftCornerClampSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerClampSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFQBlooms(on: root)
        addDFQStems(on: root)
        addDFQLeaves(on: root)
        addDFQBees(on: root)
        addDFQDew(on: root)
        addDFQGrass(on: root)
        addDFQButterfly(on: root)
        addDFQStone(on: root)
        addDFQSoil(on: root)
        addDFQCloth(on: root)
        addDFQBase(on: root)
        addDFQShadow(on: root)
        polishSoftCornerClampSetMossCrestMaterials(on: root)
    }

    private static func addDFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerClampSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFQStems(on root: SCNNode) {
        if root.childNode(withName: "htDFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerClampSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerClampSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFQBees(on root: SCNNode) {
        if root.childNode(withName: "htDFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerClampSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFQDew(on root: SCNNode) {
        if root.childNode(withName: "htDFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerClampSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerClampSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerClampSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFQStone(on root: SCNNode) {
        if root.childNode(withName: "htDFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerClampSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCornerClampSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCornerClampSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFQBase(on root: SCNNode) {
        if root.childNode(withName: "htDFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCornerClampSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCornerClampSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerClampSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
