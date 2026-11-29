import SceneKit
import UIKit

/// Soft HT SoftMeadowBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMdcBlooms(on: root)
        addMdcStems(on: root)
        addMdcLeaves(on: root)
        addMdcBees(on: root)
        addMdcDew(on: root)
        addMdcGrass(on: root)
        addMdcButterfly(on: root)
        addMdcStone(on: root)
        addMdcSoil(on: root)
        addMdcCloth(on: root)
        addMdcBase(on: root)
        addMdcShadow(on: root)
        polishSoftMeadowBlazingCrestMaterials(on: root)
    }

    private static func addMdcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMdcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdcStems(on root: SCNNode) {
        if root.childNode(withName: "htMdcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMdcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMdcBees(on root: SCNNode) {
        if root.childNode(withName: "htMdcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdcDew(on root: SCNNode) {
        if root.childNode(withName: "htMdcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMdcGrass(on root: SCNNode) {
        if root.childNode(withName: "htMdcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMdcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMdcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdcStone(on root: SCNNode) {
        if root.childNode(withName: "htMdcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdcSoil(on root: SCNNode) {
        if root.childNode(withName: "htMdcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdcCloth(on root: SCNNode) {
        if root.childNode(withName: "htMdcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdcBase(on root: SCNNode) {
        if root.childNode(withName: "htMdcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdcShadow(on root: SCNNode) {
        if root.childNode(withName: "htMdcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
