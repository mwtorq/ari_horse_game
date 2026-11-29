import SceneKit
import UIKit

/// Soft HT SoftShaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKguBlooms(on: root)
        addKguStems(on: root)
        addKguLeaves(on: root)
        addKguBees(on: root)
        addKguDew(on: root)
        addKguGrass(on: root)
        addKguButterfly(on: root)
        addKguStone(on: root)
        addKguSoil(on: root)
        addKguCloth(on: root)
        addKguBase(on: root)
        addKguShadow(on: root)
        polishSoftShaleMossCrestMaterials(on: root)
    }

    private static func addKguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKguStems(on root: SCNNode) {
        if root.childNode(withName: "htKguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKguBees(on root: SCNNode) {
        if root.childNode(withName: "htKguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKguDew(on root: SCNNode) {
        if root.childNode(withName: "htKguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKguGrass(on root: SCNNode) {
        if root.childNode(withName: "htKguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKguStone(on root: SCNNode) {
        if root.childNode(withName: "htKguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKguSoil(on root: SCNNode) {
        if root.childNode(withName: "htKguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKguCloth(on root: SCNNode) {
        if root.childNode(withName: "htKguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKguBase(on root: SCNNode) {
        if root.childNode(withName: "htKguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKguShadow(on root: SCNNode) {
        if root.childNode(withName: "htKguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKguShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
