import SceneKit
import UIKit

/// Soft HT SoftSouthernBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSouthernBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSgcBlooms(on: root)
        addSgcStems(on: root)
        addSgcLeaves(on: root)
        addSgcBees(on: root)
        addSgcDew(on: root)
        addSgcGrass(on: root)
        addSgcButterfly(on: root)
        addSgcStone(on: root)
        addSgcSoil(on: root)
        addSgcCloth(on: root)
        addSgcBase(on: root)
        addSgcShadow(on: root)
        polishSoftSouthernBlazingCrestMaterials(on: root)
    }

    private static func addSgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSouthernBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgcStems(on root: SCNNode) {
        if root.childNode(withName: "htSgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSouthernBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSouthernBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgcBees(on root: SCNNode) {
        if root.childNode(withName: "htSgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSouthernBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgcDew(on root: SCNNode) {
        if root.childNode(withName: "htSgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSouthernBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSouthernBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSouthernBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgcStone(on root: SCNNode) {
        if root.childNode(withName: "htSgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSouthernBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgcBase(on root: SCNNode) {
        if root.childNode(withName: "htSgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSouthernBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
