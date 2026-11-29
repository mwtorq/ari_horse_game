import SceneKit
import UIKit

/// Soft HT SoftRedBeltedConkCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedBeltedConkCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFuuBlooms(on: root)
        addFuuStems(on: root)
        addFuuLeaves(on: root)
        addFuuBees(on: root)
        addFuuDew(on: root)
        addFuuGrass(on: root)
        addFuuButterfly(on: root)
        addFuuStone(on: root)
        addFuuSoil(on: root)
        addFuuCloth(on: root)
        addFuuBase(on: root)
        addFuuShadow(on: root)
        polishSoftRedBeltedConkCrestMaterials(on: root)
    }

    private static func addFuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedBeltedConkCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFuuStems(on root: SCNNode) {
        if root.childNode(withName: "htFuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedBeltedConkCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedBeltedConkCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFuuBees(on root: SCNNode) {
        if root.childNode(withName: "htFuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedBeltedConkCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFuuDew(on root: SCNNode) {
        if root.childNode(withName: "htFuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedBeltedConkCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htFuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedBeltedConkCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedBeltedConkCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFuuStone(on root: SCNNode) {
        if root.childNode(withName: "htFuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedBeltedConkCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htFuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedBeltedConkCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htFuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedBeltedConkCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFuuBase(on root: SCNNode) {
        if root.childNode(withName: "htFuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedBeltedConkCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htFuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFuuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRedBeltedConkCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedBeltedConkCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
