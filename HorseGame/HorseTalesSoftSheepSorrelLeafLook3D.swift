import SceneKit
import UIKit

/// Soft HT SoftSheepSorrelLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepSorrelLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSsfBlooms(on: root)
        addSsfStems(on: root)
        addSsfLeaves(on: root)
        addSsfBees(on: root)
        addSsfDew(on: root)
        addSsfGrass(on: root)
        addSsfButterfly(on: root)
        addSsfStone(on: root)
        addSsfSoil(on: root)
        addSsfCloth(on: root)
        addSsfBase(on: root)
        addSsfShadow(on: root)
        polishSoftSheepSorrelLeafMaterials(on: root)
    }

    private static func addSsfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepSorrelLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsfStems(on root: SCNNode) {
        if root.childNode(withName: "htSsfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepSorrelLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepSorrelLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsfBees(on root: SCNNode) {
        if root.childNode(withName: "htSsfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepSorrelLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsfDew(on root: SCNNode) {
        if root.childNode(withName: "htSsfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepSorrelLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepSorrelLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepSorrelLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsfStone(on root: SCNNode) {
        if root.childNode(withName: "htSsfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepSorrelLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsfBase(on root: SCNNode) {
        if root.childNode(withName: "htSsfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheepSorrelLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepSorrelLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
