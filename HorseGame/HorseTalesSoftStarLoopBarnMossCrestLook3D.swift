import SceneKit
import UIKit

/// Soft HT SoftStarLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQYBlooms(on: root)
        addJQYStems(on: root)
        addJQYLeaves(on: root)
        addJQYBees(on: root)
        addJQYDew(on: root)
        addJQYGrass(on: root)
        addJQYButterfly(on: root)
        addJQYStone(on: root)
        addJQYSoil(on: root)
        addJQYCloth(on: root)
        addJQYBase(on: root)
        addJQYShadow(on: root)
        polishSoftStarLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQYStems(on root: SCNNode) {
        if root.childNode(withName: "htJQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQYBees(on root: SCNNode) {
        if root.childNode(withName: "htJQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQYDew(on root: SCNNode) {
        if root.childNode(withName: "htJQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQYStone(on root: SCNNode) {
        if root.childNode(withName: "htJQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQYBase(on root: SCNNode) {
        if root.childNode(withName: "htJQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
