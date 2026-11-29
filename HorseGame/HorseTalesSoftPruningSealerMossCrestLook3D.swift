import SceneKit
import UIKit

/// Soft HT SoftPruningSealerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPruningSealerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPMBlooms(on: root)
        addDPMStems(on: root)
        addDPMLeaves(on: root)
        addDPMBees(on: root)
        addDPMDew(on: root)
        addDPMGrass(on: root)
        addDPMButterfly(on: root)
        addDPMStone(on: root)
        addDPMSoil(on: root)
        addDPMCloth(on: root)
        addDPMBase(on: root)
        addDPMShadow(on: root)
        polishSoftPruningSealerMossCrestMaterials(on: root)
    }

    private static func addDPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPruningSealerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPMStems(on root: SCNNode) {
        if root.childNode(withName: "htDPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPruningSealerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPruningSealerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPMBees(on root: SCNNode) {
        if root.childNode(withName: "htDPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPruningSealerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPMDew(on root: SCNNode) {
        if root.childNode(withName: "htDPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPruningSealerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPruningSealerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPruningSealerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPMStone(on root: SCNNode) {
        if root.childNode(withName: "htDPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPruningSealerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPruningSealerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPruningSealerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPMBase(on root: SCNNode) {
        if root.childNode(withName: "htDPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPruningSealerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPruningSealerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPruningSealerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
