import SceneKit
import UIKit

/// Soft HT SoftWaveWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaveWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPYBlooms(on: root)
        addCPYStems(on: root)
        addCPYLeaves(on: root)
        addCPYBees(on: root)
        addCPYDew(on: root)
        addCPYGrass(on: root)
        addCPYButterfly(on: root)
        addCPYStone(on: root)
        addCPYSoil(on: root)
        addCPYCloth(on: root)
        addCPYBase(on: root)
        addCPYShadow(on: root)
        polishSoftWaveWasherMossCrestMaterials(on: root)
    }

    private static func addCPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaveWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPYStems(on root: SCNNode) {
        if root.childNode(withName: "htCPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaveWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaveWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPYBees(on root: SCNNode) {
        if root.childNode(withName: "htCPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaveWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPYDew(on root: SCNNode) {
        if root.childNode(withName: "htCPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaveWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaveWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaveWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPYStone(on root: SCNNode) {
        if root.childNode(withName: "htCPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaveWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaveWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaveWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPYBase(on root: SCNNode) {
        if root.childNode(withName: "htCPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaveWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaveWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaveWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
