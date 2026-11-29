import SceneKit
import UIKit

/// Soft HT SoftHatchetHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHatchetHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKSBlooms(on: root)
        addDKSStems(on: root)
        addDKSLeaves(on: root)
        addDKSBees(on: root)
        addDKSDew(on: root)
        addDKSGrass(on: root)
        addDKSButterfly(on: root)
        addDKSStone(on: root)
        addDKSSoil(on: root)
        addDKSCloth(on: root)
        addDKSBase(on: root)
        addDKSShadow(on: root)
        polishSoftHatchetHeadMossCrestMaterials(on: root)
    }

    private static func addDKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHatchetHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKSStems(on root: SCNNode) {
        if root.childNode(withName: "htDKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHatchetHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHatchetHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKSBees(on root: SCNNode) {
        if root.childNode(withName: "htDKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHatchetHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKSDew(on root: SCNNode) {
        if root.childNode(withName: "htDKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHatchetHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHatchetHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHatchetHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKSStone(on root: SCNNode) {
        if root.childNode(withName: "htDKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHatchetHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatchetHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatchetHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKSBase(on root: SCNNode) {
        if root.childNode(withName: "htDKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatchetHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatchetHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHatchetHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
