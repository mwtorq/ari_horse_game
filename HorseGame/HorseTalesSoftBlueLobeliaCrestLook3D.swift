import SceneKit
import UIKit

/// Soft HT SoftBlueLobeliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueLobeliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlcBlooms(on: root)
        addBlcStems(on: root)
        addBlcLeaves(on: root)
        addBlcBees(on: root)
        addBlcDew(on: root)
        addBlcGrass(on: root)
        addBlcButterfly(on: root)
        addBlcStone(on: root)
        addBlcSoil(on: root)
        addBlcCloth(on: root)
        addBlcBase(on: root)
        addBlcShadow(on: root)
        polishSoftBlueLobeliaCrestMaterials(on: root)
    }

    private static func addBlcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueLobeliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlcStems(on root: SCNNode) {
        if root.childNode(withName: "htBlcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueLobeliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueLobeliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlcBees(on root: SCNNode) {
        if root.childNode(withName: "htBlcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueLobeliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlcDew(on root: SCNNode) {
        if root.childNode(withName: "htBlcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueLobeliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlcGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueLobeliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueLobeliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlcStone(on root: SCNNode) {
        if root.childNode(withName: "htBlcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueLobeliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlcSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueLobeliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlcCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueLobeliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlcBase(on root: SCNNode) {
        if root.childNode(withName: "htBlcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueLobeliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlcShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueLobeliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueLobeliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
