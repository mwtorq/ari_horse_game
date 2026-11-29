import SceneKit
import UIKit

/// Soft HT SoftAllenKeySetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAllenKeySetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVQBlooms(on: root)
        addCVQStems(on: root)
        addCVQLeaves(on: root)
        addCVQBees(on: root)
        addCVQDew(on: root)
        addCVQGrass(on: root)
        addCVQButterfly(on: root)
        addCVQStone(on: root)
        addCVQSoil(on: root)
        addCVQCloth(on: root)
        addCVQBase(on: root)
        addCVQShadow(on: root)
        polishSoftAllenKeySetMossCrestMaterials(on: root)
    }

    private static func addCVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAllenKeySetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVQStems(on root: SCNNode) {
        if root.childNode(withName: "htCVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAllenKeySetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAllenKeySetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVQBees(on root: SCNNode) {
        if root.childNode(withName: "htCVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAllenKeySetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVQDew(on root: SCNNode) {
        if root.childNode(withName: "htCVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAllenKeySetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAllenKeySetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAllenKeySetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVQStone(on root: SCNNode) {
        if root.childNode(withName: "htCVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAllenKeySetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllenKeySetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllenKeySetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVQBase(on root: SCNNode) {
        if root.childNode(withName: "htCVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllenKeySetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllenKeySetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAllenKeySetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
