import SceneKit
import UIKit

/// Soft HT ConeflowerSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesConeflowerSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addCfsBlooms(on: root)
        addCfsStems(on: root)
        addCfsLeaves(on: root)
        addCfsBees(on: root)
        addCfsDew(on: root)
        addCfsGrass(on: root)
        addCfsButterfly(on: root)
        addCfsStone(on: root)
        addCfsSoil(on: root)
        addCfsCloth(on: root)
        addCfsBase(on: root)
        addCfsShadow(on: root)
        polishConeflowerSpikeMaterials(on: root)
    }

    private static func addCfsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.coneflowerSpikeBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.22, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfsStems(on root: SCNNode) {
        if root.childNode(withName: "htCfsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.coneflowerSpikeStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.11, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.coneflowerSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.25, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfsBees(on root: SCNNode) {
        if root.childNode(withName: "htCfsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.coneflowerSpikeBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.32, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfsDew(on root: SCNNode) {
        if root.childNode(withName: "htCfsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.coneflowerSpikeDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.12, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.coneflowerSpikeGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.24, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.coneflowerSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.38, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfsStone(on root: SCNNode) {
        if root.childNode(withName: "htCfsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.coneflowerSpikeStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.coneflowerSpikeSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCfsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.coneflowerSpikeCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCfsBase(on root: SCNNode) {
        if root.childNode(withName: "htCfsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.coneflowerSpikeBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCfsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.coneflowerSpikeShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishConeflowerSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
