import SceneKit
import UIKit

/// Soft HT SoftShadowBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShadowBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYFBlooms(on: root)
        addCYFStems(on: root)
        addCYFLeaves(on: root)
        addCYFBees(on: root)
        addCYFDew(on: root)
        addCYFGrass(on: root)
        addCYFButterfly(on: root)
        addCYFStone(on: root)
        addCYFSoil(on: root)
        addCYFCloth(on: root)
        addCYFBase(on: root)
        addCYFShadow(on: root)
        polishSoftShadowBoardMossCrestMaterials(on: root)
    }

    private static func addCYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShadowBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYFStems(on root: SCNNode) {
        if root.childNode(withName: "htCYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShadowBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShadowBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYFBees(on root: SCNNode) {
        if root.childNode(withName: "htCYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShadowBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYFDew(on root: SCNNode) {
        if root.childNode(withName: "htCYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShadowBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShadowBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShadowBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYFStone(on root: SCNNode) {
        if root.childNode(withName: "htCYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShadowBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYFBase(on root: SCNNode) {
        if root.childNode(withName: "htCYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShadowBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShadowBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
