import SceneKit
import UIKit

/// Soft HT SoftCotoneaster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCotoneasterLook3D {

    static func applyAll(on root: SCNNode) {
        addCtnBlooms(on: root)
        addCtnStems(on: root)
        addCtnLeaves(on: root)
        addCtnBees(on: root)
        addCtnDew(on: root)
        addCtnGrass(on: root)
        addCtnButterfly(on: root)
        addCtnStone(on: root)
        addCtnSoil(on: root)
        addCtnCloth(on: root)
        addCtnBase(on: root)
        addCtnShadow(on: root)
        polishSoftCotoneasterMaterials(on: root)
    }

    private static func addCtnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCotoneasterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtnStems(on root: SCNNode) {
        if root.childNode(withName: "htCtnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCotoneasterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCotoneasterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtnBees(on root: SCNNode) {
        if root.childNode(withName: "htCtnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCotoneasterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtnDew(on root: SCNNode) {
        if root.childNode(withName: "htCtnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCotoneasterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtnGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCotoneasterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCotoneasterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtnStone(on root: SCNNode) {
        if root.childNode(withName: "htCtnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCotoneasterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtnSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCotoneasterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtnCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCotoneasterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtnBase(on root: SCNNode) {
        if root.childNode(withName: "htCtnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCotoneasterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtnShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtnShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCotoneasterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCotoneasterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
