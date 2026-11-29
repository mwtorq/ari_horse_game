import SceneKit
import UIKit

/// Soft HT SoftEspalierAppleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEspalierAppleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOYBlooms(on: root)
        addAOYStems(on: root)
        addAOYLeaves(on: root)
        addAOYBees(on: root)
        addAOYDew(on: root)
        addAOYGrass(on: root)
        addAOYButterfly(on: root)
        addAOYStone(on: root)
        addAOYSoil(on: root)
        addAOYCloth(on: root)
        addAOYBase(on: root)
        addAOYShadow(on: root)
        polishSoftEspalierAppleMossCrestMaterials(on: root)
    }

    private static func addAOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEspalierAppleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOYStems(on root: SCNNode) {
        if root.childNode(withName: "htAOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEspalierAppleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEspalierAppleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOYBees(on root: SCNNode) {
        if root.childNode(withName: "htAOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEspalierAppleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOYDew(on root: SCNNode) {
        if root.childNode(withName: "htAOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEspalierAppleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEspalierAppleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEspalierAppleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOYStone(on root: SCNNode) {
        if root.childNode(withName: "htAOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEspalierAppleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEspalierAppleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEspalierAppleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOYBase(on root: SCNNode) {
        if root.childNode(withName: "htAOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEspalierAppleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEspalierAppleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEspalierAppleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
