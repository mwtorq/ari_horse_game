import SceneKit
import UIKit

/// Soft HT SoftSpurfowlPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurfowlPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNLBlooms(on: root)
        addBNLStems(on: root)
        addBNLLeaves(on: root)
        addBNLBees(on: root)
        addBNLDew(on: root)
        addBNLGrass(on: root)
        addBNLButterfly(on: root)
        addBNLStone(on: root)
        addBNLSoil(on: root)
        addBNLCloth(on: root)
        addBNLBase(on: root)
        addBNLShadow(on: root)
        polishSoftSpurfowlPenMossCrestMaterials(on: root)
    }

    private static func addBNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurfowlPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNLStems(on root: SCNNode) {
        if root.childNode(withName: "htBNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurfowlPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurfowlPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNLBees(on root: SCNNode) {
        if root.childNode(withName: "htBNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurfowlPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNLDew(on root: SCNNode) {
        if root.childNode(withName: "htBNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurfowlPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurfowlPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurfowlPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNLStone(on root: SCNNode) {
        if root.childNode(withName: "htBNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurfowlPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurfowlPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurfowlPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNLBase(on root: SCNNode) {
        if root.childNode(withName: "htBNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurfowlPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpurfowlPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurfowlPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
