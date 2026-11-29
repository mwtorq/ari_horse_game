import SceneKit
import UIKit

/// Soft HT SoftBarnOwlNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnOwlNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKKBlooms(on: root)
        addBKKStems(on: root)
        addBKKLeaves(on: root)
        addBKKBees(on: root)
        addBKKDew(on: root)
        addBKKGrass(on: root)
        addBKKButterfly(on: root)
        addBKKStone(on: root)
        addBKKSoil(on: root)
        addBKKCloth(on: root)
        addBKKBase(on: root)
        addBKKShadow(on: root)
        polishSoftBarnOwlNestMossCrestMaterials(on: root)
    }

    private static func addBKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnOwlNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKKStems(on root: SCNNode) {
        if root.childNode(withName: "htBKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnOwlNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnOwlNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKKBees(on root: SCNNode) {
        if root.childNode(withName: "htBKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnOwlNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKKDew(on root: SCNNode) {
        if root.childNode(withName: "htBKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnOwlNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnOwlNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnOwlNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKKStone(on root: SCNNode) {
        if root.childNode(withName: "htBKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnOwlNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnOwlNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnOwlNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKKBase(on root: SCNNode) {
        if root.childNode(withName: "htBKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnOwlNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnOwlNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnOwlNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
