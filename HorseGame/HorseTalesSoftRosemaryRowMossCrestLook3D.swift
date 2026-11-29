import SceneKit
import UIKit

/// Soft HT SoftRosemaryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosemaryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHHBlooms(on: root)
        addAHHStems(on: root)
        addAHHLeaves(on: root)
        addAHHBees(on: root)
        addAHHDew(on: root)
        addAHHGrass(on: root)
        addAHHButterfly(on: root)
        addAHHStone(on: root)
        addAHHSoil(on: root)
        addAHHCloth(on: root)
        addAHHBase(on: root)
        addAHHShadow(on: root)
        polishSoftRosemaryRowMossCrestMaterials(on: root)
    }

    private static func addAHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosemaryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHHStems(on root: SCNNode) {
        if root.childNode(withName: "htAHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosemaryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosemaryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHHBees(on root: SCNNode) {
        if root.childNode(withName: "htAHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosemaryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHHDew(on root: SCNNode) {
        if root.childNode(withName: "htAHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosemaryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosemaryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosemaryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHHStone(on root: SCNNode) {
        if root.childNode(withName: "htAHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosemaryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHHBase(on root: SCNNode) {
        if root.childNode(withName: "htAHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosemaryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosemaryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
