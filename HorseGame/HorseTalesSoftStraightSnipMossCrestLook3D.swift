import SceneKit
import UIKit

/// Soft HT SoftStraightSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStraightSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVOBlooms(on: root)
        addEVOStems(on: root)
        addEVOLeaves(on: root)
        addEVOBees(on: root)
        addEVODew(on: root)
        addEVOGrass(on: root)
        addEVOButterfly(on: root)
        addEVOStone(on: root)
        addEVOSoil(on: root)
        addEVOCloth(on: root)
        addEVOBase(on: root)
        addEVOShadow(on: root)
        polishSoftStraightSnipMossCrestMaterials(on: root)
    }

    private static func addEVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStraightSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVOStems(on root: SCNNode) {
        if root.childNode(withName: "htEVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStraightSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStraightSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVOBees(on root: SCNNode) {
        if root.childNode(withName: "htEVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStraightSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVODew(on root: SCNNode) {
        if root.childNode(withName: "htEVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStraightSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStraightSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStraightSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVOStone(on root: SCNNode) {
        if root.childNode(withName: "htEVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStraightSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVOBase(on root: SCNNode) {
        if root.childNode(withName: "htEVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStraightSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
