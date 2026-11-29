import SceneKit
import UIKit

/// Soft HT SoftPennantSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVNBlooms(on: root)
        addIVNStems(on: root)
        addIVNLeaves(on: root)
        addIVNBees(on: root)
        addIVNDew(on: root)
        addIVNGrass(on: root)
        addIVNButterfly(on: root)
        addIVNStone(on: root)
        addIVNSoil(on: root)
        addIVNCloth(on: root)
        addIVNBase(on: root)
        addIVNShadow(on: root)
        polishSoftPennantSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVNStems(on root: SCNNode) {
        if root.childNode(withName: "htIVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVNBees(on root: SCNNode) {
        if root.childNode(withName: "htIVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVNDew(on root: SCNNode) {
        if root.childNode(withName: "htIVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVNStone(on root: SCNNode) {
        if root.childNode(withName: "htIVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVNBase(on root: SCNNode) {
        if root.childNode(withName: "htIVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
