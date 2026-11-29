import SceneKit
import UIKit

/// Soft HT SoftPlaqueSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXXBlooms(on: root)
        addIXXStems(on: root)
        addIXXLeaves(on: root)
        addIXXBees(on: root)
        addIXXDew(on: root)
        addIXXGrass(on: root)
        addIXXButterfly(on: root)
        addIXXStone(on: root)
        addIXXSoil(on: root)
        addIXXCloth(on: root)
        addIXXBase(on: root)
        addIXXShadow(on: root)
        polishSoftPlaqueSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXXStems(on root: SCNNode) {
        if root.childNode(withName: "htIXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXXBees(on root: SCNNode) {
        if root.childNode(withName: "htIXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXXDew(on root: SCNNode) {
        if root.childNode(withName: "htIXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXXStone(on root: SCNNode) {
        if root.childNode(withName: "htIXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXXBase(on root: SCNNode) {
        if root.childNode(withName: "htIXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
