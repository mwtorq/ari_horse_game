import SceneKit
import UIKit

/// Soft HT SoftButtonMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtonMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBuuBlooms(on: root)
        addBuuStems(on: root)
        addBuuLeaves(on: root)
        addBuuBees(on: root)
        addBuuDew(on: root)
        addBuuGrass(on: root)
        addBuuButterfly(on: root)
        addBuuStone(on: root)
        addBuuSoil(on: root)
        addBuuCloth(on: root)
        addBuuBase(on: root)
        addBuuShadow(on: root)
        polishSoftButtonMushroomCrestMaterials(on: root)
    }

    private static func addBuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtonMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBuuStems(on root: SCNNode) {
        if root.childNode(withName: "htBuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtonMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtonMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBuuBees(on root: SCNNode) {
        if root.childNode(withName: "htBuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtonMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBuuDew(on root: SCNNode) {
        if root.childNode(withName: "htBuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtonMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htBuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtonMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtonMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBuuStone(on root: SCNNode) {
        if root.childNode(withName: "htBuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtonMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htBuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htBuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBuuBase(on root: SCNNode) {
        if root.childNode(withName: "htBuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htBuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBuuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButtonMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtonMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
