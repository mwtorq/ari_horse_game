import SceneKit
import UIKit

/// Soft HT SoftChicoryLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChicoryLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addChfBlooms(on: root)
        addChfStems(on: root)
        addChfLeaves(on: root)
        addChfBees(on: root)
        addChfDew(on: root)
        addChfGrass(on: root)
        addChfButterfly(on: root)
        addChfStone(on: root)
        addChfSoil(on: root)
        addChfCloth(on: root)
        addChfBase(on: root)
        addChfShadow(on: root)
        polishSoftChicoryLeafMaterials(on: root)
    }

    private static func addChfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChicoryLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChfStems(on root: SCNNode) {
        if root.childNode(withName: "htChfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChicoryLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChicoryLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChfBees(on root: SCNNode) {
        if root.childNode(withName: "htChfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChicoryLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChfDew(on root: SCNNode) {
        if root.childNode(withName: "htChfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChicoryLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChfGrass(on root: SCNNode) {
        if root.childNode(withName: "htChfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChicoryLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChicoryLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChfStone(on root: SCNNode) {
        if root.childNode(withName: "htChfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChicoryLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChfSoil(on root: SCNNode) {
        if root.childNode(withName: "htChfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChfCloth(on root: SCNNode) {
        if root.childNode(withName: "htChfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChfBase(on root: SCNNode) {
        if root.childNode(withName: "htChfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChfShadow(on root: SCNNode) {
        if root.childNode(withName: "htChfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChicoryLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
