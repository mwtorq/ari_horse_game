import SceneKit
import UIKit

/// Soft HT SoftCilantroCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCilantroCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCilBlooms(on: root)
        addCilStems(on: root)
        addCilLeaves(on: root)
        addCilBees(on: root)
        addCilDew(on: root)
        addCilGrass(on: root)
        addCilButterfly(on: root)
        addCilStone(on: root)
        addCilSoil(on: root)
        addCilCloth(on: root)
        addCilBase(on: root)
        addCilShadow(on: root)
        polishSoftCilantroCrestMaterials(on: root)
    }

    private static func addCilBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCilBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCilantroCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCilStems(on root: SCNNode) {
        if root.childNode(withName: "htCilStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCilantroCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCilLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCilLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCilantroCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCilBees(on root: SCNNode) {
        if root.childNode(withName: "htCilBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCilantroCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCilDew(on root: SCNNode) {
        if root.childNode(withName: "htCilDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCilantroCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCilGrass(on root: SCNNode) {
        if root.childNode(withName: "htCilGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCilantroCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCilButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCilButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCilantroCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCilStone(on root: SCNNode) {
        if root.childNode(withName: "htCilStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCilantroCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCilSoil(on root: SCNNode) {
        if root.childNode(withName: "htCilSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCilantroCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCilCloth(on root: SCNNode) {
        if root.childNode(withName: "htCilCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCilantroCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCilBase(on root: SCNNode) {
        if root.childNode(withName: "htCilBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCilantroCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCilShadow(on root: SCNNode) {
        if root.childNode(withName: "htCilShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCilShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCilantroCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCilantroCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
