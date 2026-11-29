import SceneKit
import UIKit

/// Soft HT SoftInverterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInverterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVZBlooms(on: root)
        addFVZStems(on: root)
        addFVZLeaves(on: root)
        addFVZBees(on: root)
        addFVZDew(on: root)
        addFVZGrass(on: root)
        addFVZButterfly(on: root)
        addFVZStone(on: root)
        addFVZSoil(on: root)
        addFVZCloth(on: root)
        addFVZBase(on: root)
        addFVZShadow(on: root)
        polishSoftInverterBarnMossCrestMaterials(on: root)
    }

    private static func addFVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softInverterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVZStems(on root: SCNNode) {
        if root.childNode(withName: "htFVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softInverterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softInverterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVZBees(on root: SCNNode) {
        if root.childNode(withName: "htFVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softInverterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVZDew(on root: SCNNode) {
        if root.childNode(withName: "htFVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softInverterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softInverterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softInverterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVZStone(on root: SCNNode) {
        if root.childNode(withName: "htFVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softInverterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInverterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInverterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVZBase(on root: SCNNode) {
        if root.childNode(withName: "htFVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInverterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInverterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInverterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
