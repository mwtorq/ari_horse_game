import SceneKit
import UIKit

/// Soft HT SoftPetcockAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPetcockAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELXBlooms(on: root)
        addELXStems(on: root)
        addELXLeaves(on: root)
        addELXBees(on: root)
        addELXDew(on: root)
        addELXGrass(on: root)
        addELXButterfly(on: root)
        addELXStone(on: root)
        addELXSoil(on: root)
        addELXCloth(on: root)
        addELXBase(on: root)
        addELXShadow(on: root)
        polishSoftPetcockAirMossCrestMaterials(on: root)
    }

    private static func addELXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPetcockAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELXStems(on root: SCNNode) {
        if root.childNode(withName: "htELXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPetcockAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPetcockAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELXBees(on root: SCNNode) {
        if root.childNode(withName: "htELXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPetcockAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELXDew(on root: SCNNode) {
        if root.childNode(withName: "htELXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPetcockAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELXGrass(on root: SCNNode) {
        if root.childNode(withName: "htELXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPetcockAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPetcockAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELXStone(on root: SCNNode) {
        if root.childNode(withName: "htELXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPetcockAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELXSoil(on root: SCNNode) {
        if root.childNode(withName: "htELXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPetcockAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELXCloth(on root: SCNNode) {
        if root.childNode(withName: "htELXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPetcockAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELXBase(on root: SCNNode) {
        if root.childNode(withName: "htELXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPetcockAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELXShadow(on root: SCNNode) {
        if root.childNode(withName: "htELXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPetcockAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPetcockAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
