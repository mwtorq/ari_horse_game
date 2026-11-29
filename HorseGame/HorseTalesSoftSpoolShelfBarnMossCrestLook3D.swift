import SceneKit
import UIKit

/// Soft HT SoftSpoolShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBNBlooms(on: root)
        addKBNStems(on: root)
        addKBNLeaves(on: root)
        addKBNBees(on: root)
        addKBNDew(on: root)
        addKBNGrass(on: root)
        addKBNButterfly(on: root)
        addKBNStone(on: root)
        addKBNSoil(on: root)
        addKBNCloth(on: root)
        addKBNBase(on: root)
        addKBNShadow(on: root)
        polishSoftSpoolShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBNStems(on root: SCNNode) {
        if root.childNode(withName: "htKBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBNBees(on root: SCNNode) {
        if root.childNode(withName: "htKBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBNDew(on root: SCNNode) {
        if root.childNode(withName: "htKBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBNStone(on root: SCNNode) {
        if root.childNode(withName: "htKBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBNBase(on root: SCNNode) {
        if root.childNode(withName: "htKBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
