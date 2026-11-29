import SceneKit
import UIKit

/// Soft HT SoftBarrelNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarrelNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPMBlooms(on: root)
        addCPMStems(on: root)
        addCPMLeaves(on: root)
        addCPMBees(on: root)
        addCPMDew(on: root)
        addCPMGrass(on: root)
        addCPMButterfly(on: root)
        addCPMStone(on: root)
        addCPMSoil(on: root)
        addCPMCloth(on: root)
        addCPMBase(on: root)
        addCPMShadow(on: root)
        polishSoftBarrelNutMossCrestMaterials(on: root)
    }

    private static func addCPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarrelNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPMStems(on root: SCNNode) {
        if root.childNode(withName: "htCPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarrelNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarrelNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPMBees(on root: SCNNode) {
        if root.childNode(withName: "htCPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarrelNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPMDew(on root: SCNNode) {
        if root.childNode(withName: "htCPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarrelNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarrelNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarrelNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPMStone(on root: SCNNode) {
        if root.childNode(withName: "htCPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarrelNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarrelNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarrelNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPMBase(on root: SCNNode) {
        if root.childNode(withName: "htCPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarrelNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarrelNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarrelNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
