import SceneKit
import UIKit

/// Soft HT SoftBenchGrinderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBenchGrinderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVBBlooms(on: root)
        addCVBStems(on: root)
        addCVBLeaves(on: root)
        addCVBBees(on: root)
        addCVBDew(on: root)
        addCVBGrass(on: root)
        addCVBButterfly(on: root)
        addCVBStone(on: root)
        addCVBSoil(on: root)
        addCVBCloth(on: root)
        addCVBBase(on: root)
        addCVBShadow(on: root)
        polishSoftBenchGrinderMossCrestMaterials(on: root)
    }

    private static func addCVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBenchGrinderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVBStems(on root: SCNNode) {
        if root.childNode(withName: "htCVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBenchGrinderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBenchGrinderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVBBees(on root: SCNNode) {
        if root.childNode(withName: "htCVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBenchGrinderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVBDew(on root: SCNNode) {
        if root.childNode(withName: "htCVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBenchGrinderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBenchGrinderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBenchGrinderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVBStone(on root: SCNNode) {
        if root.childNode(withName: "htCVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBenchGrinderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBenchGrinderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBenchGrinderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVBBase(on root: SCNNode) {
        if root.childNode(withName: "htCVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBenchGrinderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBenchGrinderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBenchGrinderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
