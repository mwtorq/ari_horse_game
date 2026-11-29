import SceneKit
import UIKit

/// Soft HT SoftPhillipsBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhillipsBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVSBlooms(on: root)
        addCVSStems(on: root)
        addCVSLeaves(on: root)
        addCVSBees(on: root)
        addCVSDew(on: root)
        addCVSGrass(on: root)
        addCVSButterfly(on: root)
        addCVSStone(on: root)
        addCVSSoil(on: root)
        addCVSCloth(on: root)
        addCVSBase(on: root)
        addCVSShadow(on: root)
        polishSoftPhillipsBitMossCrestMaterials(on: root)
    }

    private static func addCVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhillipsBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVSStems(on root: SCNNode) {
        if root.childNode(withName: "htCVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhillipsBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhillipsBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVSBees(on root: SCNNode) {
        if root.childNode(withName: "htCVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhillipsBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVSDew(on root: SCNNode) {
        if root.childNode(withName: "htCVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhillipsBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhillipsBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhillipsBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVSStone(on root: SCNNode) {
        if root.childNode(withName: "htCVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhillipsBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhillipsBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhillipsBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVSBase(on root: SCNNode) {
        if root.childNode(withName: "htCVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhillipsBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhillipsBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhillipsBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
