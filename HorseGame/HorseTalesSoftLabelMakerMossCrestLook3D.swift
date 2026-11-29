import SceneKit
import UIKit

/// Soft HT SoftLabelMakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabelMakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYSBlooms(on: root)
        addCYSStems(on: root)
        addCYSLeaves(on: root)
        addCYSBees(on: root)
        addCYSDew(on: root)
        addCYSGrass(on: root)
        addCYSButterfly(on: root)
        addCYSStone(on: root)
        addCYSSoil(on: root)
        addCYSCloth(on: root)
        addCYSBase(on: root)
        addCYSShadow(on: root)
        polishSoftLabelMakerMossCrestMaterials(on: root)
    }

    private static func addCYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabelMakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYSStems(on root: SCNNode) {
        if root.childNode(withName: "htCYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabelMakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabelMakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYSBees(on root: SCNNode) {
        if root.childNode(withName: "htCYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabelMakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYSDew(on root: SCNNode) {
        if root.childNode(withName: "htCYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabelMakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabelMakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabelMakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYSStone(on root: SCNNode) {
        if root.childNode(withName: "htCYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabelMakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabelMakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabelMakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYSBase(on root: SCNNode) {
        if root.childNode(withName: "htCYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabelMakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLabelMakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabelMakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
