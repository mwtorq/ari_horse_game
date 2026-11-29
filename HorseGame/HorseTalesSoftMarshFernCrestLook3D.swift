import SceneKit
import UIKit

/// Soft HT SoftMarshFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUxaBlooms(on: root)
        addUxaStems(on: root)
        addUxaLeaves(on: root)
        addUxaBees(on: root)
        addUxaDew(on: root)
        addUxaGrass(on: root)
        addUxaButterfly(on: root)
        addUxaStone(on: root)
        addUxaSoil(on: root)
        addUxaCloth(on: root)
        addUxaBase(on: root)
        addUxaShadow(on: root)
        polishSoftMarshFernCrestMaterials(on: root)
    }

    private static func addUxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUxaStems(on root: SCNNode) {
        if root.childNode(withName: "htUxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUxaBees(on root: SCNNode) {
        if root.childNode(withName: "htUxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUxaDew(on root: SCNNode) {
        if root.childNode(withName: "htUxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htUxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUxaStone(on root: SCNNode) {
        if root.childNode(withName: "htUxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htUxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMarshFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htUxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMarshFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUxaBase(on root: SCNNode) {
        if root.childNode(withName: "htUxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMarshFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htUxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUxaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMarshFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
