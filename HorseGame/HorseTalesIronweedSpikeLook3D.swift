import SceneKit
import UIKit

/// Soft HT IronweedSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIronweedSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addIwsBlooms(on: root)
        addIwsStems(on: root)
        addIwsLeaves(on: root)
        addIwsBees(on: root)
        addIwsDew(on: root)
        addIwsGrass(on: root)
        addIwsButterfly(on: root)
        addIwsStone(on: root)
        addIwsSoil(on: root)
        addIwsCloth(on: root)
        addIwsBase(on: root)
        addIwsShadow(on: root)
        polishIronweedSpikeMaterials(on: root)
    }

    private static func addIwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.ironweedSpikeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.26, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwsStems(on root: SCNNode) {
        if root.childNode(withName: "htIwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.ironweedSpikeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.13, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.ironweedSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.29, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIwsBees(on root: SCNNode) {
        if root.childNode(withName: "htIwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.ironweedSpikeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.36, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwsDew(on root: SCNNode) {
        if root.childNode(withName: "htIwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.ironweedSpikeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.14, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htIwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.ironweedSpikeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.28, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.ironweedSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.42, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIwsStone(on root: SCNNode) {
        if root.childNode(withName: "htIwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.ironweedSpikeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htIwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.ironweedSpikeSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addIwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htIwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.ironweedSpikeCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIwsBase(on root: SCNNode) {
        if root.childNode(withName: "htIwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.ironweedSpikeBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htIwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIwsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.ironweedSpikeShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIronweedSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
