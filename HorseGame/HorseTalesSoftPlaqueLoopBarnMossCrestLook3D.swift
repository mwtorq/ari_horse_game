import SceneKit
import UIKit

/// Soft HT SoftPlaqueLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYMBlooms(on: root)
        addIYMStems(on: root)
        addIYMLeaves(on: root)
        addIYMBees(on: root)
        addIYMDew(on: root)
        addIYMGrass(on: root)
        addIYMButterfly(on: root)
        addIYMStone(on: root)
        addIYMSoil(on: root)
        addIYMCloth(on: root)
        addIYMBase(on: root)
        addIYMShadow(on: root)
        polishSoftPlaqueLoopBarnMossCrestMaterials(on: root)
    }

    private static func addIYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYMStems(on root: SCNNode) {
        if root.childNode(withName: "htIYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYMBees(on root: SCNNode) {
        if root.childNode(withName: "htIYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYMDew(on root: SCNNode) {
        if root.childNode(withName: "htIYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYMStone(on root: SCNNode) {
        if root.childNode(withName: "htIYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYMBase(on root: SCNNode) {
        if root.childNode(withName: "htIYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
