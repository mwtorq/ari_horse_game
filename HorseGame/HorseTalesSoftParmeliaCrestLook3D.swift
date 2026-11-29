import SceneKit
import UIKit

/// Soft HT SoftParmeliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParmeliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPavBlooms(on: root)
        addPavStems(on: root)
        addPavLeaves(on: root)
        addPavBees(on: root)
        addPavDew(on: root)
        addPavGrass(on: root)
        addPavButterfly(on: root)
        addPavStone(on: root)
        addPavSoil(on: root)
        addPavCloth(on: root)
        addPavBase(on: root)
        addPavShadow(on: root)
        polishSoftParmeliaCrestMaterials(on: root)
    }

    private static func addPavBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPavBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softParmeliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPavStems(on root: SCNNode) {
        if root.childNode(withName: "htPavStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softParmeliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPavLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPavLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softParmeliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPavBees(on root: SCNNode) {
        if root.childNode(withName: "htPavBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softParmeliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPavDew(on root: SCNNode) {
        if root.childNode(withName: "htPavDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softParmeliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPavGrass(on root: SCNNode) {
        if root.childNode(withName: "htPavGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softParmeliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPavButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPavButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softParmeliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPavStone(on root: SCNNode) {
        if root.childNode(withName: "htPavStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softParmeliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPavSoil(on root: SCNNode) {
        if root.childNode(withName: "htPavSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParmeliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPavCloth(on root: SCNNode) {
        if root.childNode(withName: "htPavCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParmeliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPavBase(on root: SCNNode) {
        if root.childNode(withName: "htPavBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParmeliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPavShadow(on root: SCNNode) {
        if root.childNode(withName: "htPavShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPavShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParmeliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParmeliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
