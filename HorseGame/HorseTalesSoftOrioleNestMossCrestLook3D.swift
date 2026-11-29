import SceneKit
import UIKit

/// Soft HT SoftOrioleNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrioleNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIBBlooms(on: root)
        addBIBStems(on: root)
        addBIBLeaves(on: root)
        addBIBBees(on: root)
        addBIBDew(on: root)
        addBIBGrass(on: root)
        addBIBButterfly(on: root)
        addBIBStone(on: root)
        addBIBSoil(on: root)
        addBIBCloth(on: root)
        addBIBBase(on: root)
        addBIBShadow(on: root)
        polishSoftOrioleNestMossCrestMaterials(on: root)
    }

    private static func addBIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrioleNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIBStems(on root: SCNNode) {
        if root.childNode(withName: "htBIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrioleNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrioleNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIBBees(on root: SCNNode) {
        if root.childNode(withName: "htBIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrioleNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIBDew(on root: SCNNode) {
        if root.childNode(withName: "htBIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrioleNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrioleNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrioleNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIBStone(on root: SCNNode) {
        if root.childNode(withName: "htBIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrioleNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrioleNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrioleNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIBBase(on root: SCNNode) {
        if root.childNode(withName: "htBIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrioleNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrioleNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrioleNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
