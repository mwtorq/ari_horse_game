import SceneKit
import UIKit

/// Soft HT SoftSquaredToeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquaredToeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGMBlooms(on: root)
        addCGMStems(on: root)
        addCGMLeaves(on: root)
        addCGMBees(on: root)
        addCGMDew(on: root)
        addCGMGrass(on: root)
        addCGMButterfly(on: root)
        addCGMStone(on: root)
        addCGMSoil(on: root)
        addCGMCloth(on: root)
        addCGMBase(on: root)
        addCGMShadow(on: root)
        polishSoftSquaredToeMossCrestMaterials(on: root)
    }

    private static func addCGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquaredToeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGMStems(on root: SCNNode) {
        if root.childNode(withName: "htCGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquaredToeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquaredToeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGMBees(on root: SCNNode) {
        if root.childNode(withName: "htCGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquaredToeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGMDew(on root: SCNNode) {
        if root.childNode(withName: "htCGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquaredToeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquaredToeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquaredToeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGMStone(on root: SCNNode) {
        if root.childNode(withName: "htCGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquaredToeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquaredToeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquaredToeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGMBase(on root: SCNNode) {
        if root.childNode(withName: "htCGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquaredToeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquaredToeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquaredToeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
