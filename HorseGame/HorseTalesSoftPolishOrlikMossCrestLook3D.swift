import SceneKit
import UIKit

/// Soft HT SoftPolishOrlikMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolishOrlikMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQVBlooms(on: root)
        addBQVStems(on: root)
        addBQVLeaves(on: root)
        addBQVBees(on: root)
        addBQVDew(on: root)
        addBQVGrass(on: root)
        addBQVButterfly(on: root)
        addBQVStone(on: root)
        addBQVSoil(on: root)
        addBQVCloth(on: root)
        addBQVBase(on: root)
        addBQVShadow(on: root)
        polishSoftPolishOrlikMossCrestMaterials(on: root)
    }

    private static func addBQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolishOrlikMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQVStems(on root: SCNNode) {
        if root.childNode(withName: "htBQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolishOrlikMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolishOrlikMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQVBees(on root: SCNNode) {
        if root.childNode(withName: "htBQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolishOrlikMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQVDew(on root: SCNNode) {
        if root.childNode(withName: "htBQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolishOrlikMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolishOrlikMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolishOrlikMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQVStone(on root: SCNNode) {
        if root.childNode(withName: "htBQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolishOrlikMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolishOrlikMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolishOrlikMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQVBase(on root: SCNNode) {
        if root.childNode(withName: "htBQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolishOrlikMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolishOrlikMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolishOrlikMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
