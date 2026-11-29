import SceneKit
import UIKit

/// Soft HT SoftCrepuscularMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrepuscularMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEoyBlooms(on: root)
        addEoyStems(on: root)
        addEoyLeaves(on: root)
        addEoyBees(on: root)
        addEoyDew(on: root)
        addEoyGrass(on: root)
        addEoyButterfly(on: root)
        addEoyStone(on: root)
        addEoySoil(on: root)
        addEoyCloth(on: root)
        addEoyBase(on: root)
        addEoyShadow(on: root)
        polishSoftCrepuscularMossCrestMaterials(on: root)
    }

    private static func addEoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrepuscularMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEoyStems(on root: SCNNode) {
        if root.childNode(withName: "htEoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrepuscularMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrepuscularMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEoyBees(on root: SCNNode) {
        if root.childNode(withName: "htEoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrepuscularMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEoyDew(on root: SCNNode) {
        if root.childNode(withName: "htEoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrepuscularMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htEoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrepuscularMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrepuscularMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEoyStone(on root: SCNNode) {
        if root.childNode(withName: "htEoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrepuscularMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEoySoil(on root: SCNNode) {
        if root.childNode(withName: "htEoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrepuscularMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htEoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrepuscularMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEoyBase(on root: SCNNode) {
        if root.childNode(withName: "htEoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrepuscularMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htEoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEoyShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrepuscularMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrepuscularMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
