import SceneKit
import UIKit

/// Soft HT SoftValleyBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValleyBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVblBlooms(on: root)
        addVblStems(on: root)
        addVblLeaves(on: root)
        addVblBees(on: root)
        addVblDew(on: root)
        addVblGrass(on: root)
        addVblButterfly(on: root)
        addVblStone(on: root)
        addVblSoil(on: root)
        addVblCloth(on: root)
        addVblBase(on: root)
        addVblShadow(on: root)
        polishSoftValleyBlazingCrestMaterials(on: root)
    }

    private static func addVblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softValleyBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVblStems(on root: SCNNode) {
        if root.childNode(withName: "htVblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softValleyBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softValleyBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVblBees(on root: SCNNode) {
        if root.childNode(withName: "htVblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softValleyBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVblDew(on root: SCNNode) {
        if root.childNode(withName: "htVblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softValleyBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVblGrass(on root: SCNNode) {
        if root.childNode(withName: "htVblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softValleyBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softValleyBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVblStone(on root: SCNNode) {
        if root.childNode(withName: "htVblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softValleyBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVblSoil(on root: SCNNode) {
        if root.childNode(withName: "htVblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValleyBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVblCloth(on root: SCNNode) {
        if root.childNode(withName: "htVblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValleyBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVblBase(on root: SCNNode) {
        if root.childNode(withName: "htVblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValleyBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVblShadow(on root: SCNNode) {
        if root.childNode(withName: "htVblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVblShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softValleyBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValleyBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
