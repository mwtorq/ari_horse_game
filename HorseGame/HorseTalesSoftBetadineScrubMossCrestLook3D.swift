import SceneKit
import UIKit

/// Soft HT SoftBetadineScrubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBetadineScrubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJMBlooms(on: root)
        addCJMStems(on: root)
        addCJMLeaves(on: root)
        addCJMBees(on: root)
        addCJMDew(on: root)
        addCJMGrass(on: root)
        addCJMButterfly(on: root)
        addCJMStone(on: root)
        addCJMSoil(on: root)
        addCJMCloth(on: root)
        addCJMBase(on: root)
        addCJMShadow(on: root)
        polishSoftBetadineScrubMossCrestMaterials(on: root)
    }

    private static func addCJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBetadineScrubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJMStems(on root: SCNNode) {
        if root.childNode(withName: "htCJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBetadineScrubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBetadineScrubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJMBees(on root: SCNNode) {
        if root.childNode(withName: "htCJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBetadineScrubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJMDew(on root: SCNNode) {
        if root.childNode(withName: "htCJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBetadineScrubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBetadineScrubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBetadineScrubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJMStone(on root: SCNNode) {
        if root.childNode(withName: "htCJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBetadineScrubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBetadineScrubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBetadineScrubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJMBase(on root: SCNNode) {
        if root.childNode(withName: "htCJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBetadineScrubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBetadineScrubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBetadineScrubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
