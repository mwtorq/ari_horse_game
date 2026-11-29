import SceneKit
import UIKit

/// Soft HT SoftGrainBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTquBlooms(on: root)
        addTquStems(on: root)
        addTquLeaves(on: root)
        addTquBees(on: root)
        addTquDew(on: root)
        addTquGrass(on: root)
        addTquButterfly(on: root)
        addTquStone(on: root)
        addTquSoil(on: root)
        addTquCloth(on: root)
        addTquBase(on: root)
        addTquShadow(on: root)
        polishSoftGrainBinMossCrestMaterials(on: root)
    }

    private static func addTquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTquStems(on root: SCNNode) {
        if root.childNode(withName: "htTquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTquBees(on root: SCNNode) {
        if root.childNode(withName: "htTquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTquDew(on root: SCNNode) {
        if root.childNode(withName: "htTquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTquGrass(on root: SCNNode) {
        if root.childNode(withName: "htTquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTquStone(on root: SCNNode) {
        if root.childNode(withName: "htTquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTquSoil(on root: SCNNode) {
        if root.childNode(withName: "htTquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTquCloth(on root: SCNNode) {
        if root.childNode(withName: "htTquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTquBase(on root: SCNNode) {
        if root.childNode(withName: "htTquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTquShadow(on root: SCNNode) {
        if root.childNode(withName: "htTquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTquShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
