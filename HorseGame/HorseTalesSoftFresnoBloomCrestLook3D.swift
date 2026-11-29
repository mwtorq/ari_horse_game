import SceneKit
import UIKit

/// Soft HT SoftFresnoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFresnoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmmBlooms(on: root)
        addLmmStems(on: root)
        addLmmLeaves(on: root)
        addLmmBees(on: root)
        addLmmDew(on: root)
        addLmmGrass(on: root)
        addLmmButterfly(on: root)
        addLmmStone(on: root)
        addLmmSoil(on: root)
        addLmmCloth(on: root)
        addLmmBase(on: root)
        addLmmShadow(on: root)
        polishSoftFresnoBloomCrestMaterials(on: root)
    }

    private static func addLmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFresnoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmmStems(on root: SCNNode) {
        if root.childNode(withName: "htLmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFresnoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFresnoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmmBees(on root: SCNNode) {
        if root.childNode(withName: "htLmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFresnoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmmDew(on root: SCNNode) {
        if root.childNode(withName: "htLmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFresnoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFresnoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFresnoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmmStone(on root: SCNNode) {
        if root.childNode(withName: "htLmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFresnoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFresnoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFresnoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmmBase(on root: SCNNode) {
        if root.childNode(withName: "htLmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFresnoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFresnoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFresnoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
