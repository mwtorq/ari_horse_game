import SceneKit
import UIKit

/// Soft HT SoftMachinistBlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMachinistBlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFZBlooms(on: root)
        addEFZStems(on: root)
        addEFZLeaves(on: root)
        addEFZBees(on: root)
        addEFZDew(on: root)
        addEFZGrass(on: root)
        addEFZButterfly(on: root)
        addEFZStone(on: root)
        addEFZSoil(on: root)
        addEFZCloth(on: root)
        addEFZBase(on: root)
        addEFZShadow(on: root)
        polishSoftMachinistBlueMossCrestMaterials(on: root)
    }

    private static func addEFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMachinistBlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFZStems(on root: SCNNode) {
        if root.childNode(withName: "htEFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMachinistBlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMachinistBlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFZBees(on root: SCNNode) {
        if root.childNode(withName: "htEFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMachinistBlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFZDew(on root: SCNNode) {
        if root.childNode(withName: "htEFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMachinistBlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMachinistBlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMachinistBlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFZStone(on root: SCNNode) {
        if root.childNode(withName: "htEFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMachinistBlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMachinistBlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMachinistBlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFZBase(on root: SCNNode) {
        if root.childNode(withName: "htEFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMachinistBlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMachinistBlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMachinistBlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
