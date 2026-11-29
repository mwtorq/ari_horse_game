import SceneKit
import UIKit

/// Soft HT SoftMilkCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQeqBlooms(on: root)
        addQeqStems(on: root)
        addQeqLeaves(on: root)
        addQeqBees(on: root)
        addQeqDew(on: root)
        addQeqGrass(on: root)
        addQeqButterfly(on: root)
        addQeqStone(on: root)
        addQeqSoil(on: root)
        addQeqCloth(on: root)
        addQeqBase(on: root)
        addQeqShadow(on: root)
        polishSoftMilkCanMossCrestMaterials(on: root)
    }

    private static func addQeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQeqStems(on root: SCNNode) {
        if root.childNode(withName: "htQeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQeqBees(on root: SCNNode) {
        if root.childNode(withName: "htQeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQeqDew(on root: SCNNode) {
        if root.childNode(withName: "htQeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htQeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQeqStone(on root: SCNNode) {
        if root.childNode(withName: "htQeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htQeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htQeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQeqBase(on root: SCNNode) {
        if root.childNode(withName: "htQeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htQeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMilkCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
