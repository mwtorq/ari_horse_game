import SceneKit
import UIKit

/// Soft HT SoftEasternBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasternBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEbcBlooms(on: root)
        addEbcStems(on: root)
        addEbcLeaves(on: root)
        addEbcBees(on: root)
        addEbcDew(on: root)
        addEbcGrass(on: root)
        addEbcButterfly(on: root)
        addEbcStone(on: root)
        addEbcSoil(on: root)
        addEbcCloth(on: root)
        addEbcBase(on: root)
        addEbcShadow(on: root)
        polishSoftEasternBlazingCrestMaterials(on: root)
    }

    private static func addEbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasternBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbcStems(on root: SCNNode) {
        if root.childNode(withName: "htEbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasternBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasternBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEbcBees(on root: SCNNode) {
        if root.childNode(withName: "htEbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasternBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbcDew(on root: SCNNode) {
        if root.childNode(withName: "htEbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasternBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htEbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasternBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasternBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbcStone(on root: SCNNode) {
        if root.childNode(withName: "htEbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasternBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htEbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htEbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbcBase(on root: SCNNode) {
        if root.childNode(withName: "htEbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htEbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEasternBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasternBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
