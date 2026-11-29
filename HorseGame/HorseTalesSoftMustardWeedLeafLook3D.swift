import SceneKit
import UIKit

/// Soft HT SoftMustardWeedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardWeedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMwfBlooms(on: root)
        addMwfStems(on: root)
        addMwfLeaves(on: root)
        addMwfBees(on: root)
        addMwfDew(on: root)
        addMwfGrass(on: root)
        addMwfButterfly(on: root)
        addMwfStone(on: root)
        addMwfSoil(on: root)
        addMwfCloth(on: root)
        addMwfBase(on: root)
        addMwfShadow(on: root)
        polishSoftMustardWeedLeafMaterials(on: root)
    }

    private static func addMwfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardWeedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwfStems(on root: SCNNode) {
        if root.childNode(withName: "htMwfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardWeedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardWeedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwfBees(on root: SCNNode) {
        if root.childNode(withName: "htMwfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardWeedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwfDew(on root: SCNNode) {
        if root.childNode(withName: "htMwfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardWeedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwfGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardWeedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardWeedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwfStone(on root: SCNNode) {
        if root.childNode(withName: "htMwfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardWeedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwfSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwfCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwfBase(on root: SCNNode) {
        if root.childNode(withName: "htMwfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwfShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardWeedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
