import SceneKit
import UIKit

/// Soft HT SoftBootSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFNBlooms(on: root)
        addIFNStems(on: root)
        addIFNLeaves(on: root)
        addIFNBees(on: root)
        addIFNDew(on: root)
        addIFNGrass(on: root)
        addIFNButterfly(on: root)
        addIFNStone(on: root)
        addIFNSoil(on: root)
        addIFNCloth(on: root)
        addIFNBase(on: root)
        addIFNShadow(on: root)
        polishSoftBootSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFNStems(on root: SCNNode) {
        if root.childNode(withName: "htIFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFNBees(on root: SCNNode) {
        if root.childNode(withName: "htIFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFNDew(on root: SCNNode) {
        if root.childNode(withName: "htIFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFNStone(on root: SCNNode) {
        if root.childNode(withName: "htIFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFNBase(on root: SCNNode) {
        if root.childNode(withName: "htIFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
