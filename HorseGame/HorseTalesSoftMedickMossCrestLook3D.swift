import SceneKit
import UIKit

/// Soft HT SoftMedickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBkyBlooms(on: root)
        addBkyStems(on: root)
        addBkyLeaves(on: root)
        addBkyBees(on: root)
        addBkyDew(on: root)
        addBkyGrass(on: root)
        addBkyButterfly(on: root)
        addBkyStone(on: root)
        addBkySoil(on: root)
        addBkyCloth(on: root)
        addBkyBase(on: root)
        addBkyShadow(on: root)
        polishSoftMedickMossCrestMaterials(on: root)
    }

    private static func addBkyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBkyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkyStems(on root: SCNNode) {
        if root.childNode(withName: "htBkyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBkyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBkyBees(on root: SCNNode) {
        if root.childNode(withName: "htBkyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkyDew(on root: SCNNode) {
        if root.childNode(withName: "htBkyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBkyGrass(on root: SCNNode) {
        if root.childNode(withName: "htBkyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBkyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBkyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkyStone(on root: SCNNode) {
        if root.childNode(withName: "htBkyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkySoil(on root: SCNNode) {
        if root.childNode(withName: "htBkySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkySoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkyCloth(on root: SCNNode) {
        if root.childNode(withName: "htBkyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkyBase(on root: SCNNode) {
        if root.childNode(withName: "htBkyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkyShadow(on root: SCNNode) {
        if root.childNode(withName: "htBkyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkyShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
