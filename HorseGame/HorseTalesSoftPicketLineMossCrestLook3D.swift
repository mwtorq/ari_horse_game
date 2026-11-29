import SceneKit
import UIKit

/// Soft HT SoftPicketLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPicketLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNOBlooms(on: root)
        addCNOStems(on: root)
        addCNOLeaves(on: root)
        addCNOBees(on: root)
        addCNODew(on: root)
        addCNOGrass(on: root)
        addCNOButterfly(on: root)
        addCNOStone(on: root)
        addCNOSoil(on: root)
        addCNOCloth(on: root)
        addCNOBase(on: root)
        addCNOShadow(on: root)
        polishSoftPicketLineMossCrestMaterials(on: root)
    }

    private static func addCNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPicketLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNOStems(on root: SCNNode) {
        if root.childNode(withName: "htCNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPicketLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPicketLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNOBees(on root: SCNNode) {
        if root.childNode(withName: "htCNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPicketLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNODew(on root: SCNNode) {
        if root.childNode(withName: "htCNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPicketLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPicketLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPicketLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNOStone(on root: SCNNode) {
        if root.childNode(withName: "htCNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPicketLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPicketLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPicketLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNOBase(on root: SCNNode) {
        if root.childNode(withName: "htCNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPicketLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPicketLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPicketLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
