import SceneKit
import UIKit

/// Soft HT SoftStraightEdgeGuideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStraightEdgeGuideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJMBlooms(on: root)
        addEJMStems(on: root)
        addEJMLeaves(on: root)
        addEJMBees(on: root)
        addEJMDew(on: root)
        addEJMGrass(on: root)
        addEJMButterfly(on: root)
        addEJMStone(on: root)
        addEJMSoil(on: root)
        addEJMCloth(on: root)
        addEJMBase(on: root)
        addEJMShadow(on: root)
        polishSoftStraightEdgeGuideMossCrestMaterials(on: root)
    }

    private static func addEJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStraightEdgeGuideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJMStems(on root: SCNNode) {
        if root.childNode(withName: "htEJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStraightEdgeGuideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStraightEdgeGuideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJMBees(on root: SCNNode) {
        if root.childNode(withName: "htEJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStraightEdgeGuideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJMDew(on root: SCNNode) {
        if root.childNode(withName: "htEJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStraightEdgeGuideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStraightEdgeGuideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStraightEdgeGuideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJMStone(on root: SCNNode) {
        if root.childNode(withName: "htEJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStraightEdgeGuideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightEdgeGuideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightEdgeGuideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJMBase(on root: SCNNode) {
        if root.childNode(withName: "htEJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightEdgeGuideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStraightEdgeGuideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStraightEdgeGuideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
