import SceneKit
import UIKit

/// Soft HT SoftPegBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPegBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTSBlooms(on: root)
        addDTSStems(on: root)
        addDTSLeaves(on: root)
        addDTSBees(on: root)
        addDTSDew(on: root)
        addDTSGrass(on: root)
        addDTSButterfly(on: root)
        addDTSStone(on: root)
        addDTSSoil(on: root)
        addDTSCloth(on: root)
        addDTSBase(on: root)
        addDTSShadow(on: root)
        polishSoftPegBagMossCrestMaterials(on: root)
    }

    private static func addDTSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPegBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTSStems(on root: SCNNode) {
        if root.childNode(withName: "htDTSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPegBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPegBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTSBees(on root: SCNNode) {
        if root.childNode(withName: "htDTSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPegBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTSDew(on root: SCNNode) {
        if root.childNode(withName: "htDTSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPegBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPegBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPegBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTSStone(on root: SCNNode) {
        if root.childNode(withName: "htDTSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPegBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPegBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPegBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTSBase(on root: SCNNode) {
        if root.childNode(withName: "htDTSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPegBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPegBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPegBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
