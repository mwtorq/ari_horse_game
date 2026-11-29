import SceneKit
import UIKit

/// Soft HT SoftTieFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILZBlooms(on: root)
        addILZStems(on: root)
        addILZLeaves(on: root)
        addILZBees(on: root)
        addILZDew(on: root)
        addILZGrass(on: root)
        addILZButterfly(on: root)
        addILZStone(on: root)
        addILZSoil(on: root)
        addILZCloth(on: root)
        addILZBase(on: root)
        addILZShadow(on: root)
        polishSoftTieFoldBarnMossCrestMaterials(on: root)
    }

    private static func addILZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILZStems(on root: SCNNode) {
        if root.childNode(withName: "htILZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILZBees(on root: SCNNode) {
        if root.childNode(withName: "htILZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILZDew(on root: SCNNode) {
        if root.childNode(withName: "htILZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILZGrass(on root: SCNNode) {
        if root.childNode(withName: "htILZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILZStone(on root: SCNNode) {
        if root.childNode(withName: "htILZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILZSoil(on root: SCNNode) {
        if root.childNode(withName: "htILZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILZCloth(on root: SCNNode) {
        if root.childNode(withName: "htILZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILZBase(on root: SCNNode) {
        if root.childNode(withName: "htILZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILZShadow(on root: SCNNode) {
        if root.childNode(withName: "htILZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
