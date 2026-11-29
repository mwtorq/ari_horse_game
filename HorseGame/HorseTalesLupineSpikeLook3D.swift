import SceneKit
import UIKit

/// Soft HT LupineSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLupineSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addLpsBlooms(on: root)
        addLpsStems(on: root)
        addLpsLeaves(on: root)
        addLpsBees(on: root)
        addLpsDew(on: root)
        addLpsGrass(on: root)
        addLpsButterfly(on: root)
        addLpsStone(on: root)
        addLpsSoil(on: root)
        addLpsCloth(on: root)
        addLpsBase(on: root)
        addLpsShadow(on: root)
        polishLupineSpikeMaterials(on: root)
    }

    private static func addLpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.lupineSpikeBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.35, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpsStems(on root: SCNNode) {
        if root.childNode(withName: "htLpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.lupineSpikeStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.18, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.lupineSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.38, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLpsBees(on root: SCNNode) {
        if root.childNode(withName: "htLpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.lupineSpikeBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.45, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpsDew(on root: SCNNode) {
        if root.childNode(withName: "htLpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.lupineSpikeDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.2, p.z + 0.39999999999999997)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htLpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.lupineSpikeGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.37, p.z + 0.24999999999999997)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.lupineSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.51, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpsStone(on root: SCNNode) {
        if root.childNode(withName: "htLpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.lupineSpikeStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htLpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.lupineSpikeSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.39999999999999997)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addLpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htLpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.lupineSpikeCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.39999999999999997)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLpsBase(on root: SCNNode) {
        if root.childNode(withName: "htLpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.lupineSpikeBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.39999999999999997)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htLpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.lupineSpikeShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.39999999999999997)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLupineSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
