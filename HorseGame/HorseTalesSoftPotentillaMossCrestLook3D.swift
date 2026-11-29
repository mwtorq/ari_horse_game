import SceneKit
import UIKit

/// Soft HT SoftPotentillaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotentillaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJteBlooms(on: root)
        addJteStems(on: root)
        addJteLeaves(on: root)
        addJteBees(on: root)
        addJteDew(on: root)
        addJteGrass(on: root)
        addJteButterfly(on: root)
        addJteStone(on: root)
        addJteSoil(on: root)
        addJteCloth(on: root)
        addJteBase(on: root)
        addJteShadow(on: root)
        polishSoftPotentillaMossCrestMaterials(on: root)
    }

    private static func addJteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotentillaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJteStems(on root: SCNNode) {
        if root.childNode(withName: "htJteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotentillaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotentillaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJteBees(on root: SCNNode) {
        if root.childNode(withName: "htJteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotentillaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJteDew(on root: SCNNode) {
        if root.childNode(withName: "htJteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotentillaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJteGrass(on root: SCNNode) {
        if root.childNode(withName: "htJteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotentillaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotentillaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJteStone(on root: SCNNode) {
        if root.childNode(withName: "htJteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotentillaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJteSoil(on root: SCNNode) {
        if root.childNode(withName: "htJteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPotentillaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJteCloth(on root: SCNNode) {
        if root.childNode(withName: "htJteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPotentillaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJteBase(on root: SCNNode) {
        if root.childNode(withName: "htJteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPotentillaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJteShadow(on root: SCNNode) {
        if root.childNode(withName: "htJteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJteShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPotentillaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotentillaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
