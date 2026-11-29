import SceneKit
import UIKit

/// Soft HT SoftDripEmitterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDripEmitterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNBBlooms(on: root)
        addDNBStems(on: root)
        addDNBLeaves(on: root)
        addDNBBees(on: root)
        addDNBDew(on: root)
        addDNBGrass(on: root)
        addDNBButterfly(on: root)
        addDNBStone(on: root)
        addDNBSoil(on: root)
        addDNBCloth(on: root)
        addDNBBase(on: root)
        addDNBShadow(on: root)
        polishSoftDripEmitterMossCrestMaterials(on: root)
    }

    private static func addDNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDripEmitterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNBStems(on root: SCNNode) {
        if root.childNode(withName: "htDNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDripEmitterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDripEmitterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNBBees(on root: SCNNode) {
        if root.childNode(withName: "htDNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDripEmitterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNBDew(on root: SCNNode) {
        if root.childNode(withName: "htDNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDripEmitterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDripEmitterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDripEmitterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNBStone(on root: SCNNode) {
        if root.childNode(withName: "htDNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDripEmitterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDripEmitterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDripEmitterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNBBase(on root: SCNNode) {
        if root.childNode(withName: "htDNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDripEmitterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDripEmitterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDripEmitterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
