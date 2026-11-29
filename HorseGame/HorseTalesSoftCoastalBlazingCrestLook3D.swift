import SceneKit
import UIKit

/// Soft HT SoftCoastalBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoastalBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCblBlooms(on: root)
        addCblStems(on: root)
        addCblLeaves(on: root)
        addCblBees(on: root)
        addCblDew(on: root)
        addCblGrass(on: root)
        addCblButterfly(on: root)
        addCblStone(on: root)
        addCblSoil(on: root)
        addCblCloth(on: root)
        addCblBase(on: root)
        addCblShadow(on: root)
        polishSoftCoastalBlazingCrestMaterials(on: root)
    }

    private static func addCblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoastalBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCblStems(on root: SCNNode) {
        if root.childNode(withName: "htCblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoastalBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoastalBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCblBees(on root: SCNNode) {
        if root.childNode(withName: "htCblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoastalBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCblDew(on root: SCNNode) {
        if root.childNode(withName: "htCblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoastalBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCblGrass(on root: SCNNode) {
        if root.childNode(withName: "htCblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoastalBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoastalBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCblStone(on root: SCNNode) {
        if root.childNode(withName: "htCblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoastalBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCblSoil(on root: SCNNode) {
        if root.childNode(withName: "htCblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoastalBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCblCloth(on root: SCNNode) {
        if root.childNode(withName: "htCblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoastalBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCblBase(on root: SCNNode) {
        if root.childNode(withName: "htCblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoastalBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCblShadow(on root: SCNNode) {
        if root.childNode(withName: "htCblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCblShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoastalBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoastalBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
