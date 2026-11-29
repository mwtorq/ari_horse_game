import SceneKit
import UIKit

/// Soft HT SoftPinkPepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinkPepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpkBlooms(on: root)
        addPpkStems(on: root)
        addPpkLeaves(on: root)
        addPpkBees(on: root)
        addPpkDew(on: root)
        addPpkGrass(on: root)
        addPpkButterfly(on: root)
        addPpkStone(on: root)
        addPpkSoil(on: root)
        addPpkCloth(on: root)
        addPpkBase(on: root)
        addPpkShadow(on: root)
        polishSoftPinkPepperCrestMaterials(on: root)
    }

    private static func addPpkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinkPepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpkStems(on root: SCNNode) {
        if root.childNode(withName: "htPpkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinkPepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinkPepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpkBees(on root: SCNNode) {
        if root.childNode(withName: "htPpkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinkPepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpkDew(on root: SCNNode) {
        if root.childNode(withName: "htPpkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinkPepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpkGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinkPepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinkPepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpkStone(on root: SCNNode) {
        if root.childNode(withName: "htPpkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinkPepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpkSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkPepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpkCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkPepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpkBase(on root: SCNNode) {
        if root.childNode(withName: "htPpkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkPepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpkShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpkShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkPepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinkPepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
