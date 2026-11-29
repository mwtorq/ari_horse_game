import SceneKit
import UIKit

/// Soft HT SoftWoodSorrelLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodSorrelLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addWsfBlooms(on: root)
        addWsfStems(on: root)
        addWsfLeaves(on: root)
        addWsfBees(on: root)
        addWsfDew(on: root)
        addWsfGrass(on: root)
        addWsfButterfly(on: root)
        addWsfStone(on: root)
        addWsfSoil(on: root)
        addWsfCloth(on: root)
        addWsfBase(on: root)
        addWsfShadow(on: root)
        polishSoftWoodSorrelLeafMaterials(on: root)
    }

    private static func addWsfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodSorrelLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsfStems(on root: SCNNode) {
        if root.childNode(withName: "htWsfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodSorrelLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodSorrelLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsfBees(on root: SCNNode) {
        if root.childNode(withName: "htWsfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodSorrelLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsfDew(on root: SCNNode) {
        if root.childNode(withName: "htWsfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodSorrelLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsfGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodSorrelLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodSorrelLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsfStone(on root: SCNNode) {
        if root.childNode(withName: "htWsfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodSorrelLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsfSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsfCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsfBase(on root: SCNNode) {
        if root.childNode(withName: "htWsfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsfShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWoodSorrelLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodSorrelLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
