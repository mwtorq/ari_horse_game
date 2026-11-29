import SceneKit
import UIKit

/// Soft HT SoftScrubTopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrubTopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLRBlooms(on: root)
        addCLRStems(on: root)
        addCLRLeaves(on: root)
        addCLRBees(on: root)
        addCLRDew(on: root)
        addCLRGrass(on: root)
        addCLRButterfly(on: root)
        addCLRStone(on: root)
        addCLRSoil(on: root)
        addCLRCloth(on: root)
        addCLRBase(on: root)
        addCLRShadow(on: root)
        polishSoftScrubTopMossCrestMaterials(on: root)
    }

    private static func addCLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrubTopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLRStems(on root: SCNNode) {
        if root.childNode(withName: "htCLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrubTopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrubTopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLRBees(on root: SCNNode) {
        if root.childNode(withName: "htCLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrubTopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLRDew(on root: SCNNode) {
        if root.childNode(withName: "htCLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrubTopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrubTopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrubTopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLRStone(on root: SCNNode) {
        if root.childNode(withName: "htCLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrubTopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrubTopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrubTopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLRBase(on root: SCNNode) {
        if root.childNode(withName: "htCLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrubTopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScrubTopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrubTopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
