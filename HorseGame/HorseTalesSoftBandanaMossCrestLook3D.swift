import SceneKit
import UIKit

/// Soft HT SoftBandanaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandanaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBifBlooms(on: root)
        addBifStems(on: root)
        addBifLeaves(on: root)
        addBifBees(on: root)
        addBifDew(on: root)
        addBifGrass(on: root)
        addBifButterfly(on: root)
        addBifStone(on: root)
        addBifSoil(on: root)
        addBifCloth(on: root)
        addBifBase(on: root)
        addBifShadow(on: root)
        polishSoftBandanaMossCrestMaterials(on: root)
    }

    private static func addBifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandanaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBifStems(on root: SCNNode) {
        if root.childNode(withName: "htBifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandanaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandanaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBifBees(on root: SCNNode) {
        if root.childNode(withName: "htBifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandanaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBifDew(on root: SCNNode) {
        if root.childNode(withName: "htBifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandanaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBifGrass(on root: SCNNode) {
        if root.childNode(withName: "htBifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandanaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandanaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBifStone(on root: SCNNode) {
        if root.childNode(withName: "htBifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandanaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBifSoil(on root: SCNNode) {
        if root.childNode(withName: "htBifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandanaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBifCloth(on root: SCNNode) {
        if root.childNode(withName: "htBifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandanaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBifBase(on root: SCNNode) {
        if root.childNode(withName: "htBifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandanaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBifShadow(on root: SCNNode) {
        if root.childNode(withName: "htBifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBifShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandanaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandanaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
