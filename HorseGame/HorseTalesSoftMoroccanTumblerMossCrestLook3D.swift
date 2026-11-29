import SceneKit
import UIKit

/// Soft HT SoftMoroccanTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoroccanTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRKBlooms(on: root)
        addBRKStems(on: root)
        addBRKLeaves(on: root)
        addBRKBees(on: root)
        addBRKDew(on: root)
        addBRKGrass(on: root)
        addBRKButterfly(on: root)
        addBRKStone(on: root)
        addBRKSoil(on: root)
        addBRKCloth(on: root)
        addBRKBase(on: root)
        addBRKShadow(on: root)
        polishSoftMoroccanTumblerMossCrestMaterials(on: root)
    }

    private static func addBRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoroccanTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRKStems(on root: SCNNode) {
        if root.childNode(withName: "htBRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoroccanTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoroccanTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRKBees(on root: SCNNode) {
        if root.childNode(withName: "htBRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoroccanTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRKDew(on root: SCNNode) {
        if root.childNode(withName: "htBRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoroccanTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoroccanTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoroccanTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRKStone(on root: SCNNode) {
        if root.childNode(withName: "htBRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoroccanTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoroccanTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoroccanTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRKBase(on root: SCNNode) {
        if root.childNode(withName: "htBRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoroccanTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRKShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoroccanTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoroccanTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
