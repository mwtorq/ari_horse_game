import SceneKit
import UIKit

/// Soft HT SoftCollarHamesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollarHamesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKdwBlooms(on: root)
        addKdwStems(on: root)
        addKdwLeaves(on: root)
        addKdwBees(on: root)
        addKdwDew(on: root)
        addKdwGrass(on: root)
        addKdwButterfly(on: root)
        addKdwStone(on: root)
        addKdwSoil(on: root)
        addKdwCloth(on: root)
        addKdwBase(on: root)
        addKdwShadow(on: root)
        polishSoftCollarHamesMossCrestMaterials(on: root)
    }

    private static func addKdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollarHamesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKdwStems(on root: SCNNode) {
        if root.childNode(withName: "htKdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollarHamesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollarHamesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKdwBees(on root: SCNNode) {
        if root.childNode(withName: "htKdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollarHamesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKdwDew(on root: SCNNode) {
        if root.childNode(withName: "htKdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollarHamesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollarHamesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollarHamesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKdwStone(on root: SCNNode) {
        if root.childNode(withName: "htKdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollarHamesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCollarHamesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCollarHamesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKdwBase(on root: SCNNode) {
        if root.childNode(withName: "htKdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCollarHamesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKdwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCollarHamesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollarHamesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
