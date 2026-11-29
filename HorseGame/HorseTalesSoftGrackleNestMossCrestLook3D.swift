import SceneKit
import UIKit

/// Soft HT SoftGrackleNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrackleNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHYBlooms(on: root)
        addBHYStems(on: root)
        addBHYLeaves(on: root)
        addBHYBees(on: root)
        addBHYDew(on: root)
        addBHYGrass(on: root)
        addBHYButterfly(on: root)
        addBHYStone(on: root)
        addBHYSoil(on: root)
        addBHYCloth(on: root)
        addBHYBase(on: root)
        addBHYShadow(on: root)
        polishSoftGrackleNestMossCrestMaterials(on: root)
    }

    private static func addBHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrackleNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHYStems(on root: SCNNode) {
        if root.childNode(withName: "htBHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrackleNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrackleNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHYBees(on root: SCNNode) {
        if root.childNode(withName: "htBHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrackleNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHYDew(on root: SCNNode) {
        if root.childNode(withName: "htBHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrackleNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrackleNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrackleNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHYStone(on root: SCNNode) {
        if root.childNode(withName: "htBHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrackleNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrackleNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrackleNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHYBase(on root: SCNNode) {
        if root.childNode(withName: "htBHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrackleNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrackleNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrackleNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
