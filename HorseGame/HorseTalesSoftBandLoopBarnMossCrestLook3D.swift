import SceneKit
import UIKit

/// Soft HT SoftBandLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNCBlooms(on: root)
        addKNCStems(on: root)
        addKNCLeaves(on: root)
        addKNCBees(on: root)
        addKNCDew(on: root)
        addKNCGrass(on: root)
        addKNCButterfly(on: root)
        addKNCStone(on: root)
        addKNCSoil(on: root)
        addKNCCloth(on: root)
        addKNCBase(on: root)
        addKNCShadow(on: root)
        polishSoftBandLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNCStems(on root: SCNNode) {
        if root.childNode(withName: "htKNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNCBees(on root: SCNNode) {
        if root.childNode(withName: "htKNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNCDew(on root: SCNNode) {
        if root.childNode(withName: "htKNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNCStone(on root: SCNNode) {
        if root.childNode(withName: "htKNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNCBase(on root: SCNNode) {
        if root.childNode(withName: "htKNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBandLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
