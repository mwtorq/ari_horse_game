import SceneKit
import UIKit

/// Soft HT SoftScorpToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScorpToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCCBlooms(on: root)
        addDCCStems(on: root)
        addDCCLeaves(on: root)
        addDCCBees(on: root)
        addDCCDew(on: root)
        addDCCGrass(on: root)
        addDCCButterfly(on: root)
        addDCCStone(on: root)
        addDCCSoil(on: root)
        addDCCCloth(on: root)
        addDCCBase(on: root)
        addDCCShadow(on: root)
        polishSoftScorpToolMossCrestMaterials(on: root)
    }

    private static func addDCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScorpToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCCStems(on root: SCNNode) {
        if root.childNode(withName: "htDCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScorpToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScorpToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCCBees(on root: SCNNode) {
        if root.childNode(withName: "htDCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScorpToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCCDew(on root: SCNNode) {
        if root.childNode(withName: "htDCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScorpToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScorpToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScorpToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCCStone(on root: SCNNode) {
        if root.childNode(withName: "htDCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScorpToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorpToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorpToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCCBase(on root: SCNNode) {
        if root.childNode(withName: "htDCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorpToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorpToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScorpToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
