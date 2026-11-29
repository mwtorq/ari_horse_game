import SceneKit
import UIKit

/// Soft HT SoftDrivePunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrivePunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCZBlooms(on: root)
        addCCZStems(on: root)
        addCCZLeaves(on: root)
        addCCZBees(on: root)
        addCCZDew(on: root)
        addCCZGrass(on: root)
        addCCZButterfly(on: root)
        addCCZStone(on: root)
        addCCZSoil(on: root)
        addCCZCloth(on: root)
        addCCZBase(on: root)
        addCCZShadow(on: root)
        polishSoftDrivePunchMossCrestMaterials(on: root)
    }

    private static func addCCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrivePunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCZStems(on root: SCNNode) {
        if root.childNode(withName: "htCCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrivePunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrivePunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCZBees(on root: SCNNode) {
        if root.childNode(withName: "htCCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrivePunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCZDew(on root: SCNNode) {
        if root.childNode(withName: "htCCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrivePunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrivePunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrivePunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCZStone(on root: SCNNode) {
        if root.childNode(withName: "htCCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrivePunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrivePunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrivePunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCZBase(on root: SCNNode) {
        if root.childNode(withName: "htCCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrivePunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrivePunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrivePunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
