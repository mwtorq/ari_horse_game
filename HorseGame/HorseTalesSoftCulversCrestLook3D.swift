import SceneKit
import UIKit

/// Soft HT SoftCulversCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCulversCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCvcBlooms(on: root)
        addCvcStems(on: root)
        addCvcLeaves(on: root)
        addCvcBees(on: root)
        addCvcDew(on: root)
        addCvcGrass(on: root)
        addCvcButterfly(on: root)
        addCvcStone(on: root)
        addCvcSoil(on: root)
        addCvcCloth(on: root)
        addCvcBase(on: root)
        addCvcShadow(on: root)
        polishSoftCulversCrestMaterials(on: root)
    }

    private static func addCvcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCvcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCulversCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvcStems(on root: SCNNode) {
        if root.childNode(withName: "htCvcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCulversCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCvcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCvcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCulversCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCvcBees(on root: SCNNode) {
        if root.childNode(withName: "htCvcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCulversCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvcDew(on root: SCNNode) {
        if root.childNode(withName: "htCvcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCulversCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCvcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCvcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCulversCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCvcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCvcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCulversCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvcStone(on root: SCNNode) {
        if root.childNode(withName: "htCvcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCulversCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCvcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCvcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCulversCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCvcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCvcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCulversCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCvcBase(on root: SCNNode) {
        if root.childNode(withName: "htCvcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCulversCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCvcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCvcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCulversCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCulversCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
