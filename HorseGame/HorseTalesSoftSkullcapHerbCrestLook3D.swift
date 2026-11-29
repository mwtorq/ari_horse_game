import SceneKit
import UIKit

/// Soft HT SoftSkullcapHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkullcapHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSkhBlooms(on: root)
        addSkhStems(on: root)
        addSkhLeaves(on: root)
        addSkhBees(on: root)
        addSkhDew(on: root)
        addSkhGrass(on: root)
        addSkhButterfly(on: root)
        addSkhStone(on: root)
        addSkhSoil(on: root)
        addSkhCloth(on: root)
        addSkhBase(on: root)
        addSkhShadow(on: root)
        polishSoftSkullcapHerbCrestMaterials(on: root)
    }

    private static func addSkhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkullcapHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkhStems(on root: SCNNode) {
        if root.childNode(withName: "htSkhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkullcapHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkullcapHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkhBees(on root: SCNNode) {
        if root.childNode(withName: "htSkhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkullcapHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkhDew(on root: SCNNode) {
        if root.childNode(withName: "htSkhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkullcapHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkhGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkullcapHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkullcapHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkhStone(on root: SCNNode) {
        if root.childNode(withName: "htSkhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkullcapHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkhSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullcapHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkhCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullcapHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkhBase(on root: SCNNode) {
        if root.childNode(withName: "htSkhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullcapHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkhShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkhShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkullcapHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkullcapHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
