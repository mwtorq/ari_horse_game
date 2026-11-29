import SceneKit
import UIKit

/// Soft HT SoftMudPanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudPanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGFBlooms(on: root)
        addDGFStems(on: root)
        addDGFLeaves(on: root)
        addDGFBees(on: root)
        addDGFDew(on: root)
        addDGFGrass(on: root)
        addDGFButterfly(on: root)
        addDGFStone(on: root)
        addDGFSoil(on: root)
        addDGFCloth(on: root)
        addDGFBase(on: root)
        addDGFShadow(on: root)
        polishSoftMudPanMossCrestMaterials(on: root)
    }

    private static func addDGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudPanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGFStems(on root: SCNNode) {
        if root.childNode(withName: "htDGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudPanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudPanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGFBees(on root: SCNNode) {
        if root.childNode(withName: "htDGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudPanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGFDew(on root: SCNNode) {
        if root.childNode(withName: "htDGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudPanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudPanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudPanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGFStone(on root: SCNNode) {
        if root.childNode(withName: "htDGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudPanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMudPanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMudPanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGFBase(on root: SCNNode) {
        if root.childNode(withName: "htDGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMudPanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMudPanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudPanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
