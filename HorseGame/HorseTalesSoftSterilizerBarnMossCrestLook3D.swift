import SceneKit
import UIKit

/// Soft HT SoftSterilizerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSterilizerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFSBlooms(on: root)
        addGFSStems(on: root)
        addGFSLeaves(on: root)
        addGFSBees(on: root)
        addGFSDew(on: root)
        addGFSGrass(on: root)
        addGFSButterfly(on: root)
        addGFSStone(on: root)
        addGFSSoil(on: root)
        addGFSCloth(on: root)
        addGFSBase(on: root)
        addGFSShadow(on: root)
        polishSoftSterilizerBarnMossCrestMaterials(on: root)
    }

    private static func addGFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSterilizerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFSStems(on root: SCNNode) {
        if root.childNode(withName: "htGFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSterilizerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSterilizerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFSBees(on root: SCNNode) {
        if root.childNode(withName: "htGFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSterilizerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFSDew(on root: SCNNode) {
        if root.childNode(withName: "htGFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSterilizerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSterilizerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSterilizerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFSStone(on root: SCNNode) {
        if root.childNode(withName: "htGFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSterilizerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFSBase(on root: SCNNode) {
        if root.childNode(withName: "htGFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSterilizerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
