import SceneKit
import UIKit

/// Soft HT SoftThinDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThinDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUNBlooms(on: root)
        addEUNStems(on: root)
        addEUNLeaves(on: root)
        addEUNBees(on: root)
        addEUNDew(on: root)
        addEUNGrass(on: root)
        addEUNButterfly(on: root)
        addEUNStone(on: root)
        addEUNSoil(on: root)
        addEUNCloth(on: root)
        addEUNBase(on: root)
        addEUNShadow(on: root)
        polishSoftThinDollyMossCrestMaterials(on: root)
    }

    private static func addEUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThinDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUNStems(on root: SCNNode) {
        if root.childNode(withName: "htEUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThinDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThinDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUNBees(on root: SCNNode) {
        if root.childNode(withName: "htEUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThinDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUNDew(on root: SCNNode) {
        if root.childNode(withName: "htEUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThinDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThinDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThinDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUNStone(on root: SCNNode) {
        if root.childNode(withName: "htEUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThinDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThinDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThinDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUNBase(on root: SCNNode) {
        if root.childNode(withName: "htEUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThinDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThinDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThinDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
