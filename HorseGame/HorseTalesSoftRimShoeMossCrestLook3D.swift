import SceneKit
import UIKit

/// Soft HT SoftRimShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGUBlooms(on: root)
        addCGUStems(on: root)
        addCGULeaves(on: root)
        addCGUBees(on: root)
        addCGUDew(on: root)
        addCGUGrass(on: root)
        addCGUButterfly(on: root)
        addCGUStone(on: root)
        addCGUSoil(on: root)
        addCGUCloth(on: root)
        addCGUBase(on: root)
        addCGUShadow(on: root)
        polishSoftRimShoeMossCrestMaterials(on: root)
    }

    private static func addCGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGUStems(on root: SCNNode) {
        if root.childNode(withName: "htCGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGUBees(on root: SCNNode) {
        if root.childNode(withName: "htCGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGUDew(on root: SCNNode) {
        if root.childNode(withName: "htCGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGUStone(on root: SCNNode) {
        if root.childNode(withName: "htCGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGUBase(on root: SCNNode) {
        if root.childNode(withName: "htCGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
