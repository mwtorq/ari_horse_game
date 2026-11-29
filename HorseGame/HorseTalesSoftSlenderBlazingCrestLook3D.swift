import SceneKit
import UIKit

/// Soft HT SoftSlenderBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlenderBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSlxBlooms(on: root)
        addSlxStems(on: root)
        addSlxLeaves(on: root)
        addSlxBees(on: root)
        addSlxDew(on: root)
        addSlxGrass(on: root)
        addSlxButterfly(on: root)
        addSlxStone(on: root)
        addSlxSoil(on: root)
        addSlxCloth(on: root)
        addSlxBase(on: root)
        addSlxShadow(on: root)
        polishSoftSlenderBlazingCrestMaterials(on: root)
    }

    private static func addSlxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlenderBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlxStems(on root: SCNNode) {
        if root.childNode(withName: "htSlxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlenderBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlenderBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlxBees(on root: SCNNode) {
        if root.childNode(withName: "htSlxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlenderBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlxDew(on root: SCNNode) {
        if root.childNode(withName: "htSlxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlenderBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlenderBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlenderBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlxStone(on root: SCNNode) {
        if root.childNode(withName: "htSlxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlenderBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlxBase(on root: SCNNode) {
        if root.childNode(withName: "htSlxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSlenderBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlenderBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
