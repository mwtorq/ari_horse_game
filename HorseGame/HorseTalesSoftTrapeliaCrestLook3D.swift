import SceneKit
import UIKit

/// Soft HT SoftTrapeliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrapeliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmiBlooms(on: root)
        addFmiStems(on: root)
        addFmiLeaves(on: root)
        addFmiBees(on: root)
        addFmiDew(on: root)
        addFmiGrass(on: root)
        addFmiButterfly(on: root)
        addFmiStone(on: root)
        addFmiSoil(on: root)
        addFmiCloth(on: root)
        addFmiBase(on: root)
        addFmiShadow(on: root)
        polishSoftTrapeliaCrestMaterials(on: root)
    }

    private static func addFmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrapeliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmiStems(on root: SCNNode) {
        if root.childNode(withName: "htFmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrapeliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrapeliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmiBees(on root: SCNNode) {
        if root.childNode(withName: "htFmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrapeliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmiDew(on root: SCNNode) {
        if root.childNode(withName: "htFmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrapeliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrapeliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrapeliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmiStone(on root: SCNNode) {
        if root.childNode(withName: "htFmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrapeliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrapeliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrapeliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmiBase(on root: SCNNode) {
        if root.childNode(withName: "htFmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrapeliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrapeliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrapeliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
