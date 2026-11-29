import SceneKit
import UIKit

/// Soft HT SoftFieldSparrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldSparrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHTBlooms(on: root)
        addBHTStems(on: root)
        addBHTLeaves(on: root)
        addBHTBees(on: root)
        addBHTDew(on: root)
        addBHTGrass(on: root)
        addBHTButterfly(on: root)
        addBHTStone(on: root)
        addBHTSoil(on: root)
        addBHTCloth(on: root)
        addBHTBase(on: root)
        addBHTShadow(on: root)
        polishSoftFieldSparrowMossCrestMaterials(on: root)
    }

    private static func addBHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldSparrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHTStems(on root: SCNNode) {
        if root.childNode(withName: "htBHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldSparrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldSparrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHTBees(on root: SCNNode) {
        if root.childNode(withName: "htBHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldSparrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHTDew(on root: SCNNode) {
        if root.childNode(withName: "htBHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldSparrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldSparrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldSparrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHTStone(on root: SCNNode) {
        if root.childNode(withName: "htBHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldSparrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldSparrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldSparrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHTBase(on root: SCNNode) {
        if root.childNode(withName: "htBHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldSparrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldSparrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldSparrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
