import SceneKit
import UIKit

/// Soft HT SoftBitKimberwickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitKimberwickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYXBlooms(on: root)
        addHYXStems(on: root)
        addHYXLeaves(on: root)
        addHYXBees(on: root)
        addHYXDew(on: root)
        addHYXGrass(on: root)
        addHYXButterfly(on: root)
        addHYXStone(on: root)
        addHYXSoil(on: root)
        addHYXCloth(on: root)
        addHYXBase(on: root)
        addHYXShadow(on: root)
        polishSoftBitKimberwickMossCrestMaterials(on: root)
    }

    private static func addHYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitKimberwickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYXStems(on root: SCNNode) {
        if root.childNode(withName: "htHYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitKimberwickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitKimberwickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYXBees(on root: SCNNode) {
        if root.childNode(withName: "htHYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitKimberwickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYXDew(on root: SCNNode) {
        if root.childNode(withName: "htHYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitKimberwickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitKimberwickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitKimberwickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYXStone(on root: SCNNode) {
        if root.childNode(withName: "htHYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitKimberwickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitKimberwickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitKimberwickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYXBase(on root: SCNNode) {
        if root.childNode(withName: "htHYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitKimberwickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitKimberwickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitKimberwickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
