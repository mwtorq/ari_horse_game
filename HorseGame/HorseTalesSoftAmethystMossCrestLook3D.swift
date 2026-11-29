import SceneKit
import UIKit

/// Soft HT SoftAmethystMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmethystMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbqBlooms(on: root)
        addWbqStems(on: root)
        addWbqLeaves(on: root)
        addWbqBees(on: root)
        addWbqDew(on: root)
        addWbqGrass(on: root)
        addWbqButterfly(on: root)
        addWbqStone(on: root)
        addWbqSoil(on: root)
        addWbqCloth(on: root)
        addWbqBase(on: root)
        addWbqShadow(on: root)
        polishSoftAmethystMossCrestMaterials(on: root)
    }

    private static func addWbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmethystMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbqStems(on root: SCNNode) {
        if root.childNode(withName: "htWbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmethystMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmethystMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbqBees(on root: SCNNode) {
        if root.childNode(withName: "htWbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmethystMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbqDew(on root: SCNNode) {
        if root.childNode(withName: "htWbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmethystMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmethystMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmethystMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbqStone(on root: SCNNode) {
        if root.childNode(withName: "htWbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmethystMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmethystMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmethystMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbqBase(on root: SCNNode) {
        if root.childNode(withName: "htWbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmethystMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmethystMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmethystMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
