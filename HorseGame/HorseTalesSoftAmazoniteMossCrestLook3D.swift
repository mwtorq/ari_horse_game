import SceneKit
import UIKit

/// Soft HT SoftAmazoniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmazoniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJbqBlooms(on: root)
        addJbqStems(on: root)
        addJbqLeaves(on: root)
        addJbqBees(on: root)
        addJbqDew(on: root)
        addJbqGrass(on: root)
        addJbqButterfly(on: root)
        addJbqStone(on: root)
        addJbqSoil(on: root)
        addJbqCloth(on: root)
        addJbqBase(on: root)
        addJbqShadow(on: root)
        polishSoftAmazoniteMossCrestMaterials(on: root)
    }

    private static func addJbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmazoniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbqStems(on root: SCNNode) {
        if root.childNode(withName: "htJbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmazoniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmazoniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJbqBees(on root: SCNNode) {
        if root.childNode(withName: "htJbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmazoniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbqDew(on root: SCNNode) {
        if root.childNode(withName: "htJbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmazoniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htJbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmazoniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmazoniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbqStone(on root: SCNNode) {
        if root.childNode(withName: "htJbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmazoniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htJbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmazoniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htJbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmazoniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbqBase(on root: SCNNode) {
        if root.childNode(withName: "htJbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmazoniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htJbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAmazoniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmazoniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
