import SceneKit
import UIKit

/// Soft HT SoftPetrelBurrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPetrelBurrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLZBlooms(on: root)
        addBLZStems(on: root)
        addBLZLeaves(on: root)
        addBLZBees(on: root)
        addBLZDew(on: root)
        addBLZGrass(on: root)
        addBLZButterfly(on: root)
        addBLZStone(on: root)
        addBLZSoil(on: root)
        addBLZCloth(on: root)
        addBLZBase(on: root)
        addBLZShadow(on: root)
        polishSoftPetrelBurrowMossCrestMaterials(on: root)
    }

    private static func addBLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPetrelBurrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLZStems(on root: SCNNode) {
        if root.childNode(withName: "htBLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPetrelBurrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPetrelBurrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLZBees(on root: SCNNode) {
        if root.childNode(withName: "htBLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPetrelBurrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLZDew(on root: SCNNode) {
        if root.childNode(withName: "htBLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPetrelBurrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPetrelBurrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPetrelBurrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLZStone(on root: SCNNode) {
        if root.childNode(withName: "htBLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPetrelBurrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrelBurrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrelBurrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLZBase(on root: SCNNode) {
        if root.childNode(withName: "htBLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrelBurrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrelBurrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPetrelBurrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
