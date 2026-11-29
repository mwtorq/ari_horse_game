import SceneKit
import UIKit

/// Soft HT SoftTeff accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeffLook3D {

    static func applyAll(on root: SCNNode) {
        addStfBlooms(on: root)
        addStfStems(on: root)
        addStfLeaves(on: root)
        addStfBees(on: root)
        addStfDew(on: root)
        addStfGrass(on: root)
        addStfButterfly(on: root)
        addStfStone(on: root)
        addStfSoil(on: root)
        addStfCloth(on: root)
        addStfBase(on: root)
        addStfShadow(on: root)
        polishSoftTeffMaterials(on: root)
    }

    private static func addStfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeffBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStfStems(on root: SCNNode) {
        if root.childNode(withName: "htStfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeffStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeffLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStfBees(on root: SCNNode) {
        if root.childNode(withName: "htStfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeffBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStfDew(on root: SCNNode) {
        if root.childNode(withName: "htStfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeffDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStfGrass(on root: SCNNode) {
        if root.childNode(withName: "htStfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeffGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeffButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStfStone(on root: SCNNode) {
        if root.childNode(withName: "htStfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeffStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStfSoil(on root: SCNNode) {
        if root.childNode(withName: "htStfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeffSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStfCloth(on root: SCNNode) {
        if root.childNode(withName: "htStfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeffCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStfBase(on root: SCNNode) {
        if root.childNode(withName: "htStfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeffBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStfShadow(on root: SCNNode) {
        if root.childNode(withName: "htStfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeffShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeffMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
