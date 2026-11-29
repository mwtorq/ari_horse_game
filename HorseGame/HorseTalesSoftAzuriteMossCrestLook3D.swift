import SceneKit
import UIKit

/// Soft HT SoftAzuriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAzuriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEbqBlooms(on: root)
        addEbqStems(on: root)
        addEbqLeaves(on: root)
        addEbqBees(on: root)
        addEbqDew(on: root)
        addEbqGrass(on: root)
        addEbqButterfly(on: root)
        addEbqStone(on: root)
        addEbqSoil(on: root)
        addEbqCloth(on: root)
        addEbqBase(on: root)
        addEbqShadow(on: root)
        polishSoftAzuriteMossCrestMaterials(on: root)
    }

    private static func addEbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAzuriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbqStems(on root: SCNNode) {
        if root.childNode(withName: "htEbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAzuriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAzuriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEbqBees(on root: SCNNode) {
        if root.childNode(withName: "htEbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAzuriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbqDew(on root: SCNNode) {
        if root.childNode(withName: "htEbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAzuriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htEbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAzuriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAzuriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbqStone(on root: SCNNode) {
        if root.childNode(withName: "htEbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAzuriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htEbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzuriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htEbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzuriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbqBase(on root: SCNNode) {
        if root.childNode(withName: "htEbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzuriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htEbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzuriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAzuriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
