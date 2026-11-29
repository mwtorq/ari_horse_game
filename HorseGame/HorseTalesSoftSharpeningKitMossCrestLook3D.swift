import SceneKit
import UIKit

/// Soft HT SoftSharpeningKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSharpeningKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKFBlooms(on: root)
        addDKFStems(on: root)
        addDKFLeaves(on: root)
        addDKFBees(on: root)
        addDKFDew(on: root)
        addDKFGrass(on: root)
        addDKFButterfly(on: root)
        addDKFStone(on: root)
        addDKFSoil(on: root)
        addDKFCloth(on: root)
        addDKFBase(on: root)
        addDKFShadow(on: root)
        polishSoftSharpeningKitMossCrestMaterials(on: root)
    }

    private static func addDKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSharpeningKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKFStems(on root: SCNNode) {
        if root.childNode(withName: "htDKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSharpeningKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSharpeningKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKFBees(on root: SCNNode) {
        if root.childNode(withName: "htDKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSharpeningKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKFDew(on root: SCNNode) {
        if root.childNode(withName: "htDKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSharpeningKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSharpeningKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSharpeningKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKFStone(on root: SCNNode) {
        if root.childNode(withName: "htDKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSharpeningKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSharpeningKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSharpeningKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKFBase(on root: SCNNode) {
        if root.childNode(withName: "htDKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSharpeningKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSharpeningKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSharpeningKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
