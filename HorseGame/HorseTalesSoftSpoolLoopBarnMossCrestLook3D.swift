import SceneKit
import UIKit

/// Soft HT SoftSpoolLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCABlooms(on: root)
        addKCAStems(on: root)
        addKCALeaves(on: root)
        addKCABees(on: root)
        addKCADew(on: root)
        addKCAGrass(on: root)
        addKCAButterfly(on: root)
        addKCAStone(on: root)
        addKCASoil(on: root)
        addKCACloth(on: root)
        addKCABase(on: root)
        addKCAShadow(on: root)
        polishSoftSpoolLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCAStems(on root: SCNNode) {
        if root.childNode(withName: "htKCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCABees(on root: SCNNode) {
        if root.childNode(withName: "htKCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCADew(on root: SCNNode) {
        if root.childNode(withName: "htKCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCAStone(on root: SCNNode) {
        if root.childNode(withName: "htKCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCASoil(on root: SCNNode) {
        if root.childNode(withName: "htKCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCACloth(on root: SCNNode) {
        if root.childNode(withName: "htKCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCABase(on root: SCNNode) {
        if root.childNode(withName: "htKCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
