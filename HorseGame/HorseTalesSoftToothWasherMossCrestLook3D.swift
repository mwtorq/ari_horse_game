import SceneKit
import UIKit

/// Soft HT SoftToothWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToothWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPZBlooms(on: root)
        addCPZStems(on: root)
        addCPZLeaves(on: root)
        addCPZBees(on: root)
        addCPZDew(on: root)
        addCPZGrass(on: root)
        addCPZButterfly(on: root)
        addCPZStone(on: root)
        addCPZSoil(on: root)
        addCPZCloth(on: root)
        addCPZBase(on: root)
        addCPZShadow(on: root)
        polishSoftToothWasherMossCrestMaterials(on: root)
    }

    private static func addCPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softToothWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPZStems(on root: SCNNode) {
        if root.childNode(withName: "htCPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softToothWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softToothWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPZBees(on root: SCNNode) {
        if root.childNode(withName: "htCPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softToothWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPZDew(on root: SCNNode) {
        if root.childNode(withName: "htCPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softToothWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softToothWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softToothWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPZStone(on root: SCNNode) {
        if root.childNode(withName: "htCPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softToothWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPZBase(on root: SCNNode) {
        if root.childNode(withName: "htCPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToothWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
