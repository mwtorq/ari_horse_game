import SceneKit
import UIKit

/// Soft HT SoftSavannaBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSavannaBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSvzBlooms(on: root)
        addSvzStems(on: root)
        addSvzLeaves(on: root)
        addSvzBees(on: root)
        addSvzDew(on: root)
        addSvzGrass(on: root)
        addSvzButterfly(on: root)
        addSvzStone(on: root)
        addSvzSoil(on: root)
        addSvzCloth(on: root)
        addSvzBase(on: root)
        addSvzShadow(on: root)
        polishSoftSavannaBlazingCrestMaterials(on: root)
    }

    private static func addSvzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSavannaBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvzStems(on root: SCNNode) {
        if root.childNode(withName: "htSvzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSavannaBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSavannaBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvzBees(on root: SCNNode) {
        if root.childNode(withName: "htSvzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSavannaBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvzDew(on root: SCNNode) {
        if root.childNode(withName: "htSvzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSavannaBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSavannaBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSavannaBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvzStone(on root: SCNNode) {
        if root.childNode(withName: "htSvzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSavannaBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSavannaBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSavannaBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvzBase(on root: SCNNode) {
        if root.childNode(withName: "htSvzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSavannaBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvzShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSavannaBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSavannaBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
